import 'package:equatable/equatable.dart';

class ServiceCenterEntity extends Equatable {
  const ServiceCenterEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.phone,
    this.supportsCars = true,
    this.supportsMotorcycles = false,
    this.governorateCode,
    this.isSample = false,
  });

  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String? phone;
  final bool supportsCars;
  final bool supportsMotorcycles;

  /// كود المحافظة (ISO 3166-2) زي EG-C، EG-GZ، EG-ALX…
  final String? governorateCode;

  /// true معناها صف تجريبي (مفيش بيانات حقيقية للمحافظة دي).
  final bool isSample;

  @override
  List<Object?> get props => [
        id,
        name,
        address,
        latitude,
        longitude,
        phone,
        supportsCars,
        supportsMotorcycles,
        governorateCode,
        isSample,
      ];
}
