import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/repositories/service_center_repository.dart';
import '../models/service_center_model.dart';
import 'egypt_service_centers.dart';

@LazySingleton(as: ServiceCenterRepository)
class ServiceCenterRepositoryImpl implements ServiceCenterRepository {
  ServiceCenterRepositoryImpl(this._firestore);

  final FirebaseFirestore _firestore;

  /// رقم نسخة البيانات المزروعة. لو غيّرت القايمة، زوّد الرقم ده عشان
  /// التطبيق يستبدل النسخة القديمة اللي على جهاز المستخدم.
  static const int _seedVersion = 2;
  static const String _seedKey = 'service_centers_seed_version';

  Box<ServiceCenterModel> get _box =>
      Hive.box<ServiceCenterModel>(HiveBoxes.serviceCenters);

  Box<dynamic> get _settings => Hive.box<dynamic>(HiveBoxes.settings);

  /// بتحط قايمة المحافظات مرة واحدة لكل نسخة، وبتشيل أي مراكز مزروعة قديمة
  /// (زي المراكز التجريبية القديمة demo_1..8) عشان ما تتكررش.
  Future<void> _seedIfNeeded() async {
    if (_settings.get(_seedKey) == _seedVersion) return;
    for (final key in _box.keys.toList()) {
      final id = key.toString();
      if (id.startsWith('demo_') ||
          id.startsWith('eg_') ||
          id.startsWith('sample_')) {
        await _box.delete(key);
      }
    }
    for (final center in egyptServiceCenters) {
      await _box.put(center.id, center);
    }
    await _settings.put(_seedKey, _seedVersion);
  }

  @override
  Stream<List<ServiceCenterEntity>> watch() async* {
    await _seedIfNeeded();
    yield _box.values.toList();
    await for (final _ in _box.watch()) {
      yield _box.values.toList();
    }
  }

  @override
  Future<bool> refresh() async {
    try {
      final snapshot = await _firestore
          .collection(FirestoreCollections.serviceCenters)
          .get()
          .timeout(AppConstants.firestoreTimeout);
      if (snapshot.metadata.isFromCache) return false;
      if (snapshot.docs.isEmpty) return true; // نسيب قايمة المحافظات المزروعة
      final ids = <String>{};
      for (final doc in snapshot.docs) {
        ids.add(doc.id);
        await _box.put(
          doc.id,
          ServiceCenterModel.fromMap({...doc.data(), 'id': doc.id, 'synced': true}),
        );
      }
      for (final key in _box.keys.toList()) {
        if (!ids.contains(key)) await _box.delete(key);
      }
      return true;
    } on TimeoutException {
      return false;
    } on FirebaseException {
      return false;
    }
  }
}
