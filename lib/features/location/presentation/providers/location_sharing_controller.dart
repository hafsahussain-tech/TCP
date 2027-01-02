import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/services/supabase_provider.dart';
import '../../data/services/location_permission_service.dart';
import '../../domain/entities/location_point.dart';
import 'location_providers.dart';

import 'package:flutter/foundation.dart' show debugPrint;

class LocationSharingState {
  final String? vehicleId; // null = sharing band
  final bool isBusy;
  final String? error;

  const LocationSharingState({this.vehicleId, this.isBusy = false, this.error});

  bool get isSharing => vehicleId != null;
}

class LocationSharingController extends Notifier<LocationSharingState> {
  StreamSubscription<Position>? _subscription;
  DateTime? _lastEtaCall;

  @override
  LocationSharingState build() {
    ref.onDispose(() => _subscription?.cancel());
    return const LocationSharingState();
  }

  Future<void> start(String vehicleId) async {
    if (state.isBusy || state.isSharing) return;
    state = const LocationSharingState(isBusy: true);

    try {
      final access = await ref
          .read(locationPermissionServiceProvider)
          .requestAccess();

      if (access != LocationAccessStatus.granted) {
        state = LocationSharingState(error: _accessMessage(access));
        return;
      }

      final user = ref.read(supabaseClientProvider).auth.currentUser;
      if (user == null) {
        state = const LocationSharingState(error: 'Please log in again.');
        return;
      }

      await ref
          .read(startLocationSharingUseCaseProvider)
          .call(user.id, vehicleId);

      state = LocationSharingState(vehicleId: vehicleId);

      _subscription =
          Geolocator.getPositionStream(
            locationSettings: AndroidSettings(
              accuracy: LocationAccuracy.high,
              intervalDuration: const Duration(seconds: 5),
              foregroundNotificationConfig: const ForegroundNotificationConfig(
                notificationTitle: 'TCP is sharing your location',
                notificationText: 'Open the app to stop sharing.',
                enableWakeLock: true,
                setOngoing: true,
              ),
            ),
          ).listen(
            (position) => _publish(vehicleId, position),
            onError: (Object e) async {
              await stop();
              state = LocationSharingState(
                vehicleId: state.vehicleId,
                error: 'GPS stopped. Check your location settings.',
              );
            },
          );
    } catch (e) {
      state = LocationSharingState(error: e.toString());
    }
  }

  Future<void> stop() async {
    final vehicleId = state.vehicleId;
    if (vehicleId == null || state.isBusy) return;
    state = LocationSharingState(vehicleId: vehicleId, isBusy: true);

    await _subscription?.cancel();
    _subscription = null;

    try {
      await ref.read(stopLocationSharingUseCaseProvider).call(vehicleId);
      state = const LocationSharingState();
    } catch (e) {
      state = LocationSharingState(
        vehicleId: vehicleId,
        error: 'Could not stop. Check internet and tap Stop again.',
      );
    }
  }

  Future<void> _publish(String vehicleId, Position position) async {
    try {
      await ref
          .read(publishLocationUseCaseProvider)
          .call(
            vehicleId,
            LocationPoint(
              latitude: position.latitude,
              longitude: position.longitude,
              accuracy: position.accuracy,
              heading: position.heading,
              speed: position.speed,
              recordedAt: position.timestamp,
            ),
          );
      unawaited(_updateEta(vehicleId));
      if (state.vehicleId == vehicleId &&
          !state.isBusy &&
          state.error != null) {
        state = LocationSharingState(vehicleId: vehicleId);
      }
    } catch (e) {
      if (state.vehicleId == vehicleId && !state.isBusy) {
        state = LocationSharingState(
          vehicleId: vehicleId,
          error: 'Location not sent. Check your internet.',
        );
      }
    }
  }

  Future<void> _updateEta(String vehicleId) async {
    final last = _lastEtaCall;
    if (last != null && DateTime.now().difference(last).inSeconds < 60) return;
    _lastEtaCall = DateTime.now();

    try {
      final response = await ref
          .read(supabaseClientProvider)
          .functions
          .invoke('update-eta', body: {'vehicle_id': vehicleId});
      debugPrint('ETA: ${response.data}');
    } catch (e) {
      debugPrint('ETA error: $e');
    }
  }

  String _accessMessage(LocationAccessStatus status) {
    return switch (status) {
      LocationAccessStatus.serviceDisabled => 'Please turn on GPS.',
      LocationAccessStatus.permanentlyDenied =>
        'Allow location permission from app settings.',
      _ => 'Location permission is required.',
    };
  }
}

final locationSharingProvider =
    NotifierProvider<LocationSharingController, LocationSharingState>(
      LocationSharingController.new,
    );

class SelectedVehicle extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedVehicleProvider = NotifierProvider<SelectedVehicle, String?>(
  SelectedVehicle.new,
);
