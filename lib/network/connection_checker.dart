import 'package:connectivity/connectivity.dart';

class ConnectionChecker {
  ConnectionChecker(this.connectivity);
  final Connectivity connectivity;

  Future<bool> isConnectionAvailable() async {
    final result = await connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }
}
