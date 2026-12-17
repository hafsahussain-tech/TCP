import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/eta_remote_data_source.dart';
import '../../data/repositories/eta_repository_impl.dart';
import '../../domain/repositories/eta_repository.dart';
import '../../domain/usecases/create_eta_alert_usecase.dart';
import '../../domain/usecases/get_eta_alerts_usecase.dart';
import '../../domain/usecases/get_eta_settings_usecase.dart';
import '../../domain/usecases/save_eta_settings_usecase.dart';
import '../../domain/usecases/should_trigger_eta_alert_usecase.dart';

final etaRemoteDataSourceProvider = Provider<EtaRemoteDataSource>((ref) {
  return EtaRemoteDataSourceImpl();
});

final etaRepositoryProvider = Provider<EtaRepository>((ref) {
  return EtaRepositoryImpl(
    remoteDataSource: ref.watch(etaRemoteDataSourceProvider),
  );
});

final getEtaSettingsUseCaseProvider = Provider<GetEtaSettingsUseCase>((ref) {
  return GetEtaSettingsUseCase(ref.watch(etaRepositoryProvider));
});

final saveEtaSettingsUseCaseProvider = Provider<SaveEtaSettingsUseCase>((ref) {
  return SaveEtaSettingsUseCase(ref.watch(etaRepositoryProvider));
});

final getEtaAlertsUseCaseProvider = Provider<GetEtaAlertsUseCase>((ref) {
  return GetEtaAlertsUseCase(ref.watch(etaRepositoryProvider));
});

final createEtaAlertUseCaseProvider = Provider<CreateEtaAlertUseCase>((ref) {
  return CreateEtaAlertUseCase(ref.watch(etaRepositoryProvider));
});

final shouldTriggerEtaAlertUseCaseProvider =
    Provider<ShouldTriggerEtaAlertUseCase>((ref) {
      return const ShouldTriggerEtaAlertUseCase();
    });
