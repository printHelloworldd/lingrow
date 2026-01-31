import * as functions from "firebase-functions/v2/https";
import * as logger from "firebase-functions/logger";
import { defineSecret } from "firebase-functions/params";
import axios from "axios";

// Определяем секрет для v2
const geminiApiKey = defineSecret("GEMINI_API_KEY");

export const generateText = functions.onRequest(
    {
        cors: true,
        secrets: [geminiApiKey], // Указываем секрет в конфигурации
    },
    async (req, res) => {
        try {
            // Проверка метода
            if (req.method !== "POST") {
                res.status(405).json({ error: "Method not allowed" });
                return;
            }

            // Проверка тела запроса
            const requestBody = req.body;
            if (!requestBody) {
                res.status(400).json({ error: "Missing request body" });
                return;
            }

            // Получаем API ключ из секрета
            const apiKey = geminiApiKey.value();
            if (!apiKey) {
                res.status(500).json({ error: "Missing Gemini API key" });
                logger.error("Missing Gemini API key");
                console.log("Missing Gemini API key");
                return;
            }

            // Формируем URL без API ключа
            const url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

            // Отправляем запрос к Gemini API с ключом в заголовке
            const response = await axios.post(url, requestBody, {
                headers: {
                    "Content-Type": "application/json",
                    "x-goog-api-key": apiKey,
                },
            });

            res.status(200).json(response.data);
            return;
        } catch (err: any) {
            logger.error("Gemini API error", err);
            res.status(500).json({
                error: "Gemini request failed",
                details: err?.response?.data ?? err.message,
            });
            console.log("Gemini API error", err);
            return;
        }
    }
);