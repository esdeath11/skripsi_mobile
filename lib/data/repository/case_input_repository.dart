import 'package:dartz/dartz.dart';
import 'package:sipar_mobile/config/constant/constant.dart';
import 'package:sipar_mobile/data/error/failure.dart';
import 'package:sipar_mobile/data/models/calculation_result.dart';
import 'package:sipar_mobile/data/repository/base_repository.dart';

class CaseInputRepository extends BaseRepository {
  CaseInputRepository(super.dio, super.connectionChecker);

  Future<Either<Failure, List<CalculationResult>>> getCalculation(
      List<String> symptomsIdList) {
    return sendRequest<List<CalculationResult>>(() async {
      List<CalculationResult> calculationResults = [];
      final response = await dio.post(POST_CALCULATE_SIMILARITY_URL, data: {
        "data": {
          "kodeKasus": symptomsIdList,
        }
      });
      for (var result in response.data['data']) {
        calculationResults.add(CalculationResult.fromJson(result));
      }
      return calculationResults;
    });
  }
}
