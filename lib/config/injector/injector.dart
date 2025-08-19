import 'package:connectivity/connectivity.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_it/get_it.dart';
import 'package:sipar_mobile/config/constant/constant.dart';
import 'package:sipar_mobile/data/repository/case_input_repository.dart';
import 'package:sipar_mobile/data/repository/disease_repository.dart';
import 'package:sipar_mobile/data/repository/solution_repository.dart';
import 'package:sipar_mobile/data/repository/symptoms_repository.dart';
import 'package:sipar_mobile/feature/case_input/controller/case_input_controller.dart';
import 'package:sipar_mobile/feature/case_input_result/controller/case_input__result_controller.dart';
import 'package:sipar_mobile/feature/disease_details/controller/disease_details_controller.dart';
import 'package:sipar_mobile/feature/disease_edit/controller/disease_edit_controller.dart';
import 'package:sipar_mobile/feature/disease_list/controller/disease_list_controller.dart';
import 'package:sipar_mobile/feature/solution_details/controller/solution_details_controller.dart';
import 'package:sipar_mobile/feature/solution_edit/controller/solution_edit_controller.dart';
import 'package:sipar_mobile/feature/solution_edit/solution_input/controller/solution_input_controller.dart';
import 'package:sipar_mobile/feature/solution_edit/symptoms_input/controller/symptoms_input_controller.dart';
import 'package:sipar_mobile/feature/solution_list/controller/solution_list_controller.dart';
import 'package:sipar_mobile/feature/symptoms_details/controller/symptoms_details_controller.dart';
import 'package:sipar_mobile/feature/symptoms_edit/controller/symptoms_edit_controller.dart';
import 'package:sipar_mobile/feature/symptoms_list/controller/symptoms_list_controller.dart';
import 'package:sipar_mobile/network/connection_checker.dart';
import 'package:sipar_mobile/network/interceptor.dart';

final getIt = GetIt.I;

void initializeDependencies() {
  getIt.registerSingleton(DioInterceptor());
  setupDio();

  getIt.registerSingleton(Connectivity());
  getIt.registerSingleton(ConnectionChecker(getIt<Connectivity>()));
  getIt.registerFactory(
      () => SolutionRepository(getIt<Dio>(), getIt<ConnectionChecker>()));
  getIt.registerFactory(() => SolutionListController(
      getIt<SolutionRepository>(), getIt<DiseaseRepository>()));
  getIt.registerFactory(
    () => SolutionDetailsController(
      getIt<SolutionRepository>(),
      getIt<DiseaseRepository>(),
      getIt<SymptomsRepository>(),
    ),
  );
  getIt.registerFactory(
      () => SymptomsRepository(getIt<Dio>(), getIt<ConnectionChecker>()));
  getIt.registerFactory(
      () => SymptomsListController(getIt<SymptomsRepository>()));
  getIt.registerFactory(
      () => SymptomsDetailController(getIt<SymptomsRepository>()));
  getIt.registerSingleton(
    DiseaseRepository(getIt<Dio>(), getIt<ConnectionChecker>()),
  );
  getIt
      .registerFactory(() => DiseaseListController(getIt<DiseaseRepository>()));
  getIt.registerFactory(
      () => DiseaseDetailsController(getIt<DiseaseRepository>()));

  getIt.registerSingleton(
    CaseInputRepository(getIt<Dio>(), getIt<ConnectionChecker>()),
  );

  getIt.registerFactory(() => CaseInputController(
      getIt<SymptomsRepository>(), getIt<CaseInputRepository>()));
  getIt.registerFactory(
    () => CaseInputResultController(
      getIt<CaseInputRepository>(),
      getIt<SolutionRepository>(),
      getIt<DiseaseRepository>(),
    ),
  );

  getIt
      .registerFactory(() => DiseaseEditController(getIt<DiseaseRepository>()));

  getIt.registerFactory(
      () => SymptomsEditController(getIt<SymptomsRepository>()));

  getIt.registerFactory(
    () => SolutionEditController(
      getIt<SolutionRepository>(),
      getIt<DiseaseRepository>(),
      getIt<SymptomsRepository>(),
    ),
  );
  getIt.registerFactory(() => SolutionInputController());
  getIt.registerFactory(
    () => SymptomsInputController(
      getIt<SymptomsRepository>(),
    ),
  );
}

void setupDio() {
  final dio = Dio()
    ..options = BaseOptions(
      baseUrl: API_ENDPOINT,
      connectTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    )
    ..interceptors.add(getIt<DioInterceptor>());

  // ignore: deprecated_member_use
  (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate = (client) {
    client.badCertificateCallback = (cert, host, port) => true;
    return client;
  };

  getIt.registerSingleton<Dio>(dio);
}
