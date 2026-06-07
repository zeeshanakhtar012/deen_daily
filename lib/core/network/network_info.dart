import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkInfo extends GetxService {
  final RxBool isConnected = true.obs;
  late final InternetConnectionChecker _checker;

  Future<NetworkInfo> init() async {
    _checker = InternetConnectionChecker.instance;
    isConnected.value = await _checker.hasConnection;
    _checker.onStatusChange.listen((status) {
      isConnected.value = status == InternetConnectionStatus.connected;
    });
    return this;
  }

  Future<bool> get isConnectedNow => _checker.hasConnection;
}
