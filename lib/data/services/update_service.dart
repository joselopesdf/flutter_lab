
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../domain/models/update_status.dart';

class UpdateService {
  UpdateService({FirebaseRemoteConfig? remoteConfig})
      : _remoteConfig = remoteConfig ?? FirebaseRemoteConfig.instance;

  final FirebaseRemoteConfig _remoteConfig;

  Future<UpdateStatus> check() async {
    // 1. Que versão está instalada?
    final info = await PackageInfo.fromPlatform();
    final currentBuild = int.tryParse(info.buildNumber) ?? 0;

    // 2. Valores de segurança, se nunca houver internet
    await _remoteConfig.setDefaults(const {
      'min_supported_build': 0,
      'latest_build': 0,
    });

    // 3. Com que frequência pode ir buscar valores novos
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval:
      kDebugMode ? Duration.zero : const Duration(hours: 1),
    ));

    // 4. Buscar os valores da consola e ativá-los
    try {
      await _remoteConfig.fetchAndActivate();
    } catch (e) {
      debugPrint('Remote Config falhou, a usar valores guardados: $e');
    }

    // 5. Decidir
    return decideUpdate(
      currentBuild: currentBuild,
      minSupportedBuild: _remoteConfig.getInt('min_supported_build'),
      latestBuild: _remoteConfig.getInt('latest_build'),
    );
  }
}