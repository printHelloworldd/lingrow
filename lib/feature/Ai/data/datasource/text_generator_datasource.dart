import 'package:dio/dio.dart';
import 'package:lingrow/feature/Ai/data/model/gemini_response.dart';
import 'package:lingrow/feature/Ai/data/model/text_generation_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'text_generator_datasource.g.dart';

@RestApi(baseUrl: "http://13.48.127.66:8080/api/v1/gemini")
abstract class TextGeneratorDatasource {
  factory TextGeneratorDatasource(Dio dio, {String? baseUrl}) =
      _TextGeneratorDatasource;

  @POST("/generateText")
  Future<GeminiResponse> generateText(
    @Body() TextGenerationDto body,
    @Header("Authorization") String token,
  );
}
