import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:sipar_mobile/config/constant/constant.dart';
import 'package:sipar_mobile/data/error/failure.dart';
import 'package:sipar_mobile/data/models/disease.dart';
import 'package:sipar_mobile/data/models/disease_details.dart';
import 'package:sipar_mobile/data/repository/base_repository.dart';

class DiseaseRepository extends BaseRepository {
  DiseaseRepository(super.dio, super.connectionChecker);

  Future<Either<Failure, List<Disease>>> getDiseaseList() async =>
      sendRequest<List<Disease>>(
        () async {
          List<Disease> diseaseList = [];
          final response = await dio.get(GET_DISEASE_URL);
          for (var disease in response.data['data']) {
            diseaseList.add(Disease.fromJson(disease));
          }
          return diseaseList;
        },
      );

  Future<Either<Failure, DiseaseDetails>> getDiseaseDetails(
          {required String diseaseId}) async =>
      sendRequest<DiseaseDetails>(
        () async {
          final response = await dio.post(POST_DISEASE_DETAILS_URL, data: {
            "data": {
              "kode": diseaseId,
            }
          });
          if (response.data['data'] != null &&
              List<dynamic>.from(response.data['data']).isNotEmpty) {
            return DiseaseDetails.fromJson(response.data['data'][0]);
          } else {
            throw Exception();
          }
        },
      );

  Future<Either<Failure, void>> editDiseaseImage({
    required File image,
    required String kode,
  }) async =>
      sendRequest<void>(
        () async {
          String? fileName = image.path.split('/').last;
          final readyImage =
              await MultipartFile.fromFile(image.path, filename: fileName);
          FormData formData = FormData.fromMap({
            "image": readyImage,
            "kode": kode,
          });

          await dio.put(
            PUT_UPLOAD_DISEASE_IMAGE_URL,
            data: formData,
          );
        },
      );

  Future<Either<Failure, void>> addDiseaseImage({
    required File image,
    required String kode,
  }) async =>
      sendRequest<void>(
        () async {
          String? fileName = image.path.split('/').last;
          final readyImage =
              await MultipartFile.fromFile(image.path, filename: fileName);
          FormData formData = FormData.fromMap({
            "image": readyImage,
            "kode_penyakit": kode,
          });

          await dio.post(
            POST_UPLOAD_DISEASE_IMAGE_URL,
            data: formData,
          );
        },
      );

  Future<Either<Failure, Disease>> addDisease(
          {required String disease}) async =>
      sendRequest<Disease>(
        () async {
          final response = await dio.post(
            POST_ADD_DISEASE_URL,
            data: {
              "data": {
                "penyakit": disease,
              }
            },
          );

          return Disease.fromJson(response.data['data']);
        },
      );

  Future<Either<Failure, void>> deleteDisease({required String kode}) async =>
      sendRequest(() async => await dio.delete("$DELETE_DISEASE_URL/$kode"));

  Future<Either<Failure, void>> editDisease({
    required String kode,
    required String penyakit,
  }) async =>
      sendRequest<void>(
        () async => await dio.put(
          PUT_DISEASE_EDIT_URL,
          data: {
            "data": {
              "column": ["PENYAKIT"],
              "values": [penyakit],
              "kode": kode,
            }
          },
        ),
      );
}
