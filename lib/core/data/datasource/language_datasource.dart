import 'package:dio/dio.dart';
import 'package:lingrow/core/data/model/language_dto_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'language_datasource.g.dart';

@RestApi(baseUrl: "http://13.48.127.66:8080/api/v1/language")
abstract class LanguageDatasource {
  factory LanguageDatasource(Dio dio, {String? baseUrl}) = _LanguageDatasource;

  @GET("/languages")
  Future<List<LanguageDtoModel>> getLanguages(
    @Header("Authorization") String token,
  );
}
