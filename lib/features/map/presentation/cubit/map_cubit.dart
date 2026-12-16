import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/utils/data_status.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/repositories/service_center_repository.dart';

/// حالة إذن الموقع.
///
/// [unknown] معناها "لسه بنسأل" — مش "مرفوض". الشاشة ما تعرضش رسالة رفض وهي
/// لسه بتسأل، وإلا الرسالة بتفضل ظاهرة حتى بعد ما الإذن يتقبل.
enum LocationAccess { unknown, granted, denied, deniedForever, serviceDisabled }

class MapState extends Equatable {
  const MapState({
    this.status = DataStatus.loading,
    this.centers = const [],
    this.access = LocationAccess.unknown,
    this.userLat,
    this.userLng,
    this.query = '',
    this.type,
    this.selectedId,
    this.checking = false,
    this.positionFailed = false,
  });

  final DataStatus status;
  final List<ServiceCenterEntity> centers;
  final LocationAccess access;
  final double? userLat;
  final double? userLng;
  final String query;
  final VehicleType? type;
  final String? selectedId;

  /// بنسأل على الإذن أو بنجيب أول قراءة موقع.
  final bool checking;

  /// الإذن تمام بس مفيش قراءة موقع لسه (GPS ضعيف أو مقفول من النظام).
  final bool positionFailed;

  bool get hasPosition => userLat != null && userLng != null;

  /// المسافة بالمتر لو موقع المستخدم معروف.
  double? distanceTo(ServiceCenterEntity c) => hasPosition
      ? Geolocator.distanceBetween(userLat!, userLng!, c.latitude, c.longitude)
      : null;

  /// المراكز بعد البحث والفلتر، والأقرب أولاً لو الموقع معروف.
  List<ServiceCenterEntity> get visible {
    final q = query.trim().toLowerCase();
    final list = centers.where((c) {
      if (type == VehicleType.car && !c.supportsCars) return false;
      if (type == VehicleType.motorcycle && !c.supportsMotorcycles) return false;
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) || c.address.toLowerCase().contains(q);
    }).toList();
    if (hasPosition) {
      list.sort((a, b) => distanceTo(a)!.compareTo(distanceTo(b)!));
    }
    return list;
  }

  MapState copyWith({
    DataStatus? status,
    List<ServiceCenterEntity>? centers,
    LocationAccess? access,
    double? userLat,
    double? userLng,
    String? query,
    VehicleType? type,
    bool clearType = false,
    String? selectedId,
    bool clearSelected = false,
    bool? checking,
    bool? positionFailed,
  }) =>
      MapState(
        status: status ?? this.status,
        centers: centers ?? this.centers,
        access: access ?? this.access,
        userLat: userLat ?? this.userLat,
        userLng: userLng ?? this.userLng,
        query: query ?? this.query,
        type: clearType ? null : (type ?? this.type),
        selectedId: clearSelected ? null : (selectedId ?? this.selectedId),
        checking: checking ?? this.checking,
        positionFailed: positionFailed ?? this.positionFailed,
      );

  @override
  List<Object?> get props => [
        status,
        centers,
        access,
        userLat,
        userLng,
        query,
        type,
        selectedId,
        checking,
        positionFailed,
      ];
}

@injectable
class MapCubit extends Cubit<MapState> {
  MapCubit(this._repository) : super(const MapState()) {
    _subscription = _repository.watch().listen(
          (data) => _safeEmit(state.copyWith(status: DataStatus.ready, centers: data)),
          onError: (Object _) => _safeEmit(state.copyWith(status: DataStatus.failure)),
        );
    unawaited(_repository.refresh());
    _watchServiceStatus();
  }

  final ServiceCenterRepository _repository;
  StreamSubscription<List<ServiceCenterEntity>>? _subscription;
  StreamSubscription<Position>? _positionStream;
  StreamSubscription<ServiceStatus>? _serviceStream;
  Timer? _fixTimer;
  bool _checking = false;

  void _safeEmit(MapState next) {
    if (!isClosed) emit(next);
  }

  void setQuery(String query) => emit(state.copyWith(query: query));

  void setType(VehicleType? type) => emit(
        type == null ? state.copyWith(clearType: true) : state.copyWith(type: type),
      );

  void select(String? id) => emit(
        id == null ? state.copyWith(clearSelected: true) : state.copyWith(selectedId: id),
      );

  Future<void> retryLoad() async {
    emit(state.copyWith(status: DataStatus.loading));
    await _repository.refresh();
    if (state.status == DataStatus.loading) {
      emit(state.copyWith(status: DataStatus.ready));
    }
  }

  /// بيطلب إذن الموقع ويجيب مكان المستخدم. لو مرفوض، الشاشة بتعرض البحث اليدوي.
  Future<void> requestLocation() => _resolve(askPermission: true);

  /// بيفحص الحالة من غير ما يسأل المستخدم تاني.
  /// بيتنادى لما التطبيق يرجع من إعدادات النظام أو من إعدادات التطبيق.
  Future<void> refreshAccess() => _resolve(askPermission: false);

  /// زرار "إعادة المحاولة" في كارت "مفيش قراءة موقع".
  Future<void> retryLocation() async {
    if (state.access != LocationAccess.granted) {
      await requestLocation();
      return;
    }
    _fixTimer?.cancel();
    _safeEmit(state.copyWith(checking: true, positionFailed: false));
    await _startWatching();
    _safeEmit(state.copyWith(checking: false));
  }

  Future<void> _resolve({required bool askPermission}) async {
    if (_checking) return;
    _checking = true;
    _safeEmit(state.copyWith(checking: true, positionFailed: false));
    try {
      // ١) خدمة الموقع شغالة من النظام؟
      final serviceOn = await Geolocator.isLocationServiceEnabled();
      if (!serviceOn) {
        _stopWatching();
        _safeEmit(state.copyWith(
          access: LocationAccess.serviceDisabled,
          checking: false,
        ));
        return;
      }

      // ٢) الإذن نفسه.
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied && askPermission) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        _stopWatching();
        _safeEmit(state.copyWith(
          access: LocationAccess.deniedForever,
          checking: false,
        ));
        return;
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        _stopWatching();
        _safeEmit(state.copyWith(
          access: LocationAccess.denied,
          checking: false,
        ));
        return;
      }

      // ٣) الإذن تمام: رسالة التفعيل تقع هنا، قبل ما نجيب القراءة.
      _safeEmit(state.copyWith(
        access: LocationAccess.granted,
        checking: false,
        positionFailed: false,
      ));
      await _startWatching();
    } catch (_) {
      // الخدمة نفسها رفضت النداء. منسيبش الشاشة في حالة "لسه بنسأل" للأبد.
      _safeEmit(state.copyWith(
        access: state.access == LocationAccess.unknown
            ? LocationAccess.denied
            : state.access,
        checking: false,
        positionFailed: !state.hasPosition,
      ));
    } finally {
      _checking = false;
    }
  }

  Future<void> _startWatching() async {
    // لو النظام عنده قراءة قديمة، نعرضها فوراً لحد ما الجي بي إس يجيب الجديدة.
    if (!state.hasPosition) {
      try {
        final last = await Geolocator.getLastKnownPosition();
        if (last != null) {
          _safeEmit(state.copyWith(
            userLat: last.latitude,
            userLng: last.longitude,
            positionFailed: false,
          ));
        }
      } catch (_) {
        // مفيش قراءة قديمة، عادي.
      }
    }

    await _positionStream?.cancel();
    if (isClosed) return;

    // الستريم هو اللي بيخلي الموقع يتحدّث. طلب واحد بـ timeout كان بيقع
    // في أول ١٢ ثانية (خصوصاً جوه البيت) ومش بيحاول تاني خالص.
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).listen(
      (position) {
        _fixTimer?.cancel();
        _safeEmit(state.copyWith(
          userLat: position.latitude,
          userLng: position.longitude,
          positionFailed: false,
        ));
      },
      onError: (Object _) {},
      cancelOnError: false,
    );

    // لو مفيش أي قراءة خلال ٢٠ ثانية، نقول له إن المشكلة في القراءة مش في الإذن.
    if (!state.hasPosition) {
      _fixTimer?.cancel();
      _fixTimer = Timer(const Duration(seconds: 20), () {
        if (!isClosed && !state.hasPosition) {
          _safeEmit(state.copyWith(positionFailed: true));
        }
      });
    }
  }

  /// بيسمع لفتح/قفل خدمة الموقع من كارت الإشعارات، فالكارت بيختفي لوحده.
  void _watchServiceStatus() {
    try {
      _serviceStream = Geolocator.getServiceStatusStream().listen(
        (status) {
          if (status == ServiceStatus.enabled) {
            unawaited(refreshAccess());
          } else {
            _stopWatching();
            _safeEmit(state.copyWith(
              access: LocationAccess.serviceDisabled,
              positionFailed: false,
            ));
          }
        },
        onError: (Object _) {},
        cancelOnError: false,
      );
    } catch (_) {
      // مش مدعوم على المنصة دي، مفيش مشكلة.
    }
  }

  void _stopWatching() {
    _fixTimer?.cancel();
    _fixTimer = null;
    unawaited(_positionStream?.cancel());
    _positionStream = null;
  }

  Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  @override
  Future<void> close() async {
    _fixTimer?.cancel();
    await _positionStream?.cancel();
    await _serviceStream?.cancel();
    await _subscription?.cancel();
    return super.close();
  }
}
