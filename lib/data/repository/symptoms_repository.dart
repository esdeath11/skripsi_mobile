import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:sipar_mobile/config/constant/constant.dart';
import 'package:sipar_mobile/data/error/failure.dart';
import 'package:sipar_mobile/data/models/symptoms.dart';
import 'package:sipar_mobile/data/models/symptoms_details.dart';
import 'package:sipar_mobile/data/repository/base_repository.dart';

class SymptomsRepository extends BaseRepository {
  SymptomsRepository(super.dio, super.connectionChecker);

  Future<Either<Failure, List<Symptoms>>> getSymptomsList() async =>
      sendRequest<List<Symptoms>>(
        () async {
          List<Symptoms> symptomsList = [];
          final response = await dio.get(GET_SYMPTOMS_URL);
          for (var symptoms in response.data['data']) {
            symptomsList.add(Symptoms.fromJson(symptoms));
          }
          return symptomsList;
        },
      );

  Future<Either<Failure, SymptomsDetails>> getSymptomsDetails(
          {required String symptomsId}) async =>
      sendRequest<SymptomsDetails>(
        () async {
          final response = await dio.post(POST_SYMPTOMS_DETAILS_URL, data: {
            "data": {
              "kode": symptomsId,
            }
          });
          if (response.data['data'] != null &&
              List<dynamic>.from(response.data['data']).isNotEmpty) {
            return SymptomsDetails.fromJson(response.data['data'][0]);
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
            PUT_UPLOAD_SYMPTOMS_IMAGE_URL,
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
          FormData formData = FormData.fromMap(
            {
              "image": readyImage,
              "kode_gejala": kode,
            },
          );

          await dio.post(
            POST_UPLOAD_SYMPTOMS_IMAGE_URL,
            data: formData,
          );
        },
      );

  Future<Either<Failure, Symptoms>> addSymptoms({
    required int weight,
    required String symptoms,
  }) async =>
      sendRequest<Symptoms>(
        () async {
          final response = await dio.post(
            POST_ADD_SYMPTOMS_URL,
            data: {
              "data": {
                "gejala": symptoms,
                "bobot": weight,
              }
            },
          );

          return Symptoms.fromJson(response.data['data']);
        },
      );

  Future<Either<Failure, void>> deleteSymptoms({required String kode}) async =>
      sendRequest(() async => await dio.delete("$DELETE_SYMPTOMS_URL/$kode"));

  Future<Either<Failure, void>> editSymptoms({
    required String kode,
    required String gejala,
    required int bobot,
  }) async =>
      sendRequest<void>(
        () async => await dio.put(
          PUT_SYMPTOMS_EDIT_URL,
          data: {
            "data": {
              "column": ["GEJALA", "BOBOT"],
              "values": [gejala, bobot],
              "kode": kode,
            }
          },
        ),
      );
}
