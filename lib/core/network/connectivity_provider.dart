import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

@riverpod
Stream<bool> isOnline(Ref ref) {
  return Connectivity().onConnectivityChanged.map(
    (result) =>
        result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi),
  );
}
