/// محافظات مصر الـ٢٧، بترتيب العرض: القاهرة والجيزة والقليوبية الأول،
/// بعدها الدلتا، بعدها القناة وسيناء، بعدها الصعيد، بعدها المحافظات الحدودية.
class EgyptGovernorate {
  const EgyptGovernorate({
    required this.code,
    required this.nameAr,
    required this.nameEn,
    required this.latitude,
    required this.longitude,
  });

  /// كود ISO 3166-2 زي ما هو في OpenStreetMap (مثال: EG-C للقاهرة).
  final String code;
  final String nameAr;
  final String nameEn;

  /// إحداثيات عاصمة المحافظة — بتستخدم كموقع لصفوف البيانات التجريبية.
  final double latitude;
  final double longitude;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;
}

const List<EgyptGovernorate> egyptGovernorates = [
  EgyptGovernorate(code: 'EG-C', nameAr: 'القاهرة', nameEn: 'Cairo', latitude: 30.0444, longitude: 31.2357),
  EgyptGovernorate(code: 'EG-GZ', nameAr: 'الجيزة', nameEn: 'Giza', latitude: 30.0131, longitude: 31.2089),
  EgyptGovernorate(code: 'EG-KB', nameAr: 'القليوبية', nameEn: 'Qalyubia', latitude: 30.4647, longitude: 31.1848),
  EgyptGovernorate(code: 'EG-ALX', nameAr: 'الإسكندرية', nameEn: 'Alexandria', latitude: 31.2001, longitude: 29.9187),
  EgyptGovernorate(code: 'EG-BH', nameAr: 'البحيرة', nameEn: 'Beheira', latitude: 31.0341, longitude: 30.4682),
  EgyptGovernorate(code: 'EG-KFS', nameAr: 'كفر الشيخ', nameEn: 'Kafr El Sheikh', latitude: 31.1107, longitude: 30.9388),
  EgyptGovernorate(code: 'EG-GH', nameAr: 'الغربية', nameEn: 'Gharbia', latitude: 30.7865, longitude: 31.0004),
  EgyptGovernorate(code: 'EG-MNF', nameAr: 'المنوفية', nameEn: 'Menoufia', latitude: 30.5556, longitude: 31.0090),
  EgyptGovernorate(code: 'EG-DK', nameAr: 'الدقهلية', nameEn: 'Dakahlia', latitude: 31.0409, longitude: 31.3785),
  EgyptGovernorate(code: 'EG-DT', nameAr: 'دمياط', nameEn: 'Damietta', latitude: 31.4165, longitude: 31.8133),
  EgyptGovernorate(code: 'EG-SHR', nameAr: 'الشرقية', nameEn: 'Sharqia', latitude: 30.5877, longitude: 31.5020),
  EgyptGovernorate(code: 'EG-PTS', nameAr: 'بورسعيد', nameEn: 'Port Said', latitude: 31.2653, longitude: 32.3019),
  EgyptGovernorate(code: 'EG-IS', nameAr: 'الإسماعيلية', nameEn: 'Ismailia', latitude: 30.5965, longitude: 32.2715),
  EgyptGovernorate(code: 'EG-SUZ', nameAr: 'السويس', nameEn: 'Suez', latitude: 29.9668, longitude: 32.5498),
  EgyptGovernorate(code: 'EG-SIN', nameAr: 'شمال سيناء', nameEn: 'North Sinai', latitude: 31.1316, longitude: 33.7984),
  EgyptGovernorate(code: 'EG-JS', nameAr: 'جنوب سيناء', nameEn: 'South Sinai', latitude: 28.2410, longitude: 33.6222),
  EgyptGovernorate(code: 'EG-BA', nameAr: 'البحر الأحمر', nameEn: 'Red Sea', latitude: 27.2579, longitude: 33.8116),
  EgyptGovernorate(code: 'EG-FYM', nameAr: 'الفيوم', nameEn: 'Fayoum', latitude: 29.3084, longitude: 30.8428),
  EgyptGovernorate(code: 'EG-BNS', nameAr: 'بني سويف', nameEn: 'Beni Suef', latitude: 29.0744, longitude: 31.0979),
  EgyptGovernorate(code: 'EG-MN', nameAr: 'المنيا', nameEn: 'Minya', latitude: 28.1099, longitude: 30.7503),
  EgyptGovernorate(code: 'EG-AST', nameAr: 'أسيوط', nameEn: 'Asyut', latitude: 27.1809, longitude: 31.1837),
  EgyptGovernorate(code: 'EG-SHG', nameAr: 'سوهاج', nameEn: 'Sohag', latitude: 26.5591, longitude: 31.6957),
  EgyptGovernorate(code: 'EG-QN', nameAr: 'قنا', nameEn: 'Qena', latitude: 26.1551, longitude: 32.7160),
  EgyptGovernorate(code: 'EG-LX', nameAr: 'الأقصر', nameEn: 'Luxor', latitude: 25.6872, longitude: 32.6396),
  EgyptGovernorate(code: 'EG-ASN', nameAr: 'أسوان', nameEn: 'Aswan', latitude: 24.0889, longitude: 32.8998),
  EgyptGovernorate(code: 'EG-WAD', nameAr: 'الوادي الجديد', nameEn: 'New Valley', latitude: 25.4514, longitude: 30.5464),
  EgyptGovernorate(code: 'EG-MT', nameAr: 'مطروح', nameEn: 'Matruh', latitude: 31.3543, longitude: 27.2373),
];

EgyptGovernorate? governorateByCode(String? code) {
  if (code == null) return null;
  for (final g in egyptGovernorates) {
    if (g.code == code) return g;
  }
  return null;
}

/// اسم المحافظة حسب اللغة. أي كود مش معروف بيرجع "محافظات تانية".
String governorateName(String? code, String languageCode) {
  final governorate = governorateByCode(code);
  if (governorate != null) return governorate.name(languageCode);
  return languageCode == 'ar' ? 'محافظات تانية' : 'Other governorates';
}

/// ترتيب المحافظة في القايمة (المش معروفة بتروح الآخر).
int governorateOrder(String? code) {
  if (code == null) return egyptGovernorates.length;
  for (var i = 0; i < egyptGovernorates.length; i++) {
    if (egyptGovernorates[i].code == code) return i;
  }
  return egyptGovernorates.length;
}
