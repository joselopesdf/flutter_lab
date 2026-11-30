import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/logging/app_logger.dart';
import '../../domain/models/update_status.dart';

/// Verifica se a app instalada precisa de ser atualizada.
///
/// Política: se a verificação falhar (sem Firebase, sem rede, etc.),
/// NÃO bloqueamos o utilizador — devolvemos [UpdateStatus.upToDate].
class UpdateService {
  UpdateService({FirebaseRemoteConfig? remoteConfig})
      : _remoteConfig = remoteConfig;

  /// Só é usado nos testes. Em produção fica null e pedimos a instância
  /// dentro do try (se o Firebase não arrancou, isto lança uma exceção).
  final FirebaseRemoteConfig? _remoteConfig;

  static const _tag = 'UPDATE';

  Future<UpdateStatus> check() async {
    try {
      final remoteConfig = _remoteConfig ?? FirebaseRemoteConfig.instance;

      // 1. Que versão está instalada?
      final info = await PackageInfo.fromPlatform();
      final currentBuild = int.tryParse(info.buildNumber) ?? 0;

      // 2. Valores de segurança, se nunca houver internet.
      await remoteConfig.setDefaults(const {
        'min_supported_build': 0,
        'latest_build': 0,
      });

      // 3. Com que frequência pode ir buscar valores novos.
      await remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval:
            kDebugMode ? Duration.zero : const Duration(hours: 1),
      ));

      // 4. Buscar os valores da consola e ativá-los (sem rede: usa os guardados).
      try {
        await remoteConfig.fetchAndActivate();
      } catch (e) {
        AppLogger.warning(_tag, 'fetch falhou, a usar valores guardados: $e');
      }

      // 5. Decidir.
      final minBuild = remoteConfig.getInt('min_supported_build');
      final latestBuild = remoteConfig.getInt('latest_build');
      AppLogger.info(
        _tag,
        'build $currentBuild | mínima $minBuild | mais recente $latestBuild',
      );

      return decideUpdate(
        currentBuild: currentBuild,
        minSupportedBuild: minBuild,
        latestBuild: latestBuild,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        _tag,
        'verificação falhou, a app segue sem aviso',
        error,
        stackTrace,
      );
      return UpdateStatus.upToDate;
    }
  }
}
