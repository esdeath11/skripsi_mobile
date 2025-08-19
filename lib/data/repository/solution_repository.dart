import 'package:dartz/dartz.dart';
import 'package:sipar_mobile/config/constant/constant.dart';
import 'package:sipar_mobile/data/error/failure.dart';
import 'package:sipar_mobile/data/models/solution.dart';
import 'package:sipar_mobile/data/models/solution_details.dart';
import 'package:sipar_mobile/data/repository/base_repository.dart';

class SolutionRepository extends BaseRepository {
  SolutionRepository(super.dio, super.connectionChecker);

  Future<Either<Failure, List<Solution>>> getSolutonList() async =>
      sendRequest<List<Solution>>(
        () async {
          List<Solution> solutionList = [];
          final response = await dio.get(GET_SOLUTION_URL);
          for (var solution in response.data['data']) {
            solutionList.add(Solution.fromJson(solution));
          }
          return solutionList;
        },
      );

  Future<Either<Failure, SolutionDetails>> getSolutionDetails(
          {required String solutionId}) async =>
      sendRequest<SolutionDetails>(
        () async {
          // throw Exception();
          final response = await dio.post(POST_SOLUTION_DETAILS_URL, data: {
            "data": {
              "kode": solutionId,
            }
          });
          if (response.data['data'] != null &&
              List<dynamic>.from(response.data['data']).isNotEmpty) {
            return SolutionDetails.fromJson(response.data['data'][0]);
          } else {
            throw Exception();
          }
        },
      );

  Future<Either<Failure, void>> submitEditSolution({
    required String diseaseId,
    required List<String> symptoms,
    required List<String> weights,
    required int weightTotal,
    required List<String> solutions,
    required String solutionId,
  }) async =>
      sendRequest<void>(() async {
        await dio.put(PUT_SOLUTION_EDIT_URL, data: {
          "data": {
            "column": [
              "KODE_PENYAKIT",
              "KODE_GEJALA",
              "BOBOT_PENYAKIT",
              "BOBOT_TOTAL",
              "SOLUSI"
            ],
            "values": [
              diseaseId,
              symptoms.join(', '),
              weights.join(', '),
              weightTotal.toString(),
              solutions.join('|'),
            ],
            "kode": solutionId,
          },
        });
      });

  Future<Either<Failure, void>> submitAddSolution({
    required String diseaseId,
    required List<String> symptoms,
    required List<String> weights,
    required int weightTotal,
    required List<String> solutions,
  }) async =>
      sendRequest<void>(
        () async {
          await dio.post(
            POST_ADD_SOLUTION_URL,
            data: {
              "data": {
                "kode_penyakit": diseaseId,
                "kode_gejala": symptoms.join(', '),
                "bobot_gejala": weights.join(', '),
                "bobot_total": weightTotal.toString(),
                "solusi": solutions.join('|'),
              }
            },
          );
        },
      );

  Future<Either<Failure, void>> deleteSolution(
          {required String solutionId}) async =>
      sendRequest<void>(
          () async => await dio.delete("$DELETE_SOLUSI_URL$solutionId"));
}
