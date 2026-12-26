import 'package:flutter/widgets.dart';

/// نصوص الشاشات الجديدة بالعربي والإنجليزي.
///
/// ليه مش في arb؟ عشان الملفات دي تشتغل أول ما تحطها من غير ما تحتاج
/// `flutter gen-l10n` قبلها. لو حبيت تنقلها للترجمة: نفس المفاتيح موجودة
/// في ملف `l10n-keys.txt` اللي مع التسليم.
class UiTexts {
  const UiTexts(this.isArabic);

  factory UiTexts.of(BuildContext context) =>
      UiTexts(Localizations.localeOf(context).languageCode == 'ar');

  final bool isArabic;

  String get centers => isArabic ? 'مراكز الصيانة' : 'Service centers';

  String get centersSubtitle => isArabic
      ? 'مراكز حقيقية من OpenStreetMap، مرتّبة بالمحافظة'
      : 'Real centers from OpenStreetMap, grouped by governorate';

  String get call => isArabic ? 'اتصل' : 'Call';

  String callNumber(String number) =>
      isArabic ? 'اتصل · $number' : 'Call · $number';

  String get phoneMissing => isArabic ? 'الرقم غير متوفر' : 'No number';

  String get noPhoneNumber => isArabic
      ? 'مفيش رقم تليفون مسجّل للمركز ده.'
      : 'This center has no phone number recorded.';

  String cannotCall(String number) => isArabic
      ? 'مش قادر أفتح تطبيق الاتصال. الرقم: $number'
      : "Couldn't open the phone app. Number: $number";

  String get searchNumber => isArabic ? 'ابحث عن الرقم' : 'Search the number';

  String get directions => isArabic ? 'الاتجاهات' : 'Directions';

  String get cannotOpenLink => isArabic
      ? 'مش قادر أفتح الرابط على الجهاز ده.'
      : "Couldn't open that link on this device.";

  String get sampleData => isArabic ? 'بيانات تجريبية' : 'Sample data';

  String get sampleNote => isArabic
      ? 'مفيش مركز مسجّل في OpenStreetMap للمحافظة دي، فالصف ده مثال للشكل بس. ضيف مركز حقيقي من Firestore.'
      : 'OpenStreetMap has no recorded center in this governorate, so this row is only a layout example. Add a real one from Firestore.';

  String centersCount(int count) =>
      isArabic ? '$count مركز' : '$count centers';

  String get allGovernorates => isArabic ? 'كل المحافظات' : 'All governorates';

  String get dataNote => isArabic
      ? 'الأسماء والأرقام دي مأخوذة من OpenStreetMap زي ما هي. المحافظات اللي مفيهاش بيانات ليها صفوف مكتوب عليها «بيانات تجريبية».'
      : 'These names and numbers come from OpenStreetMap as recorded. Governorates with no data show rows labelled “Sample data”.';

  /// سطر حقوق OpenStreetMap — لازم يفضل ظاهر مع بيانات المراكز (رخصة ODbL).
  String get osmAttribution => isArabic
      ? 'بيانات المراكز من OpenStreetMap © مساهمو OpenStreetMap، بموجب رخصة ODbL'
      : 'Center data from OpenStreetMap © OpenStreetMap contributors, under the ODbL licence';

  String get nextDue => isArabic ? 'أقرب ميعاد' : 'Next due';

  String get logService => isArabic ? 'سجّل صيانة' : 'Log service';

  String get showAll => isArabic ? 'شوف الكل' : 'Show all';

  String get governorate => isArabic ? 'المحافظة' : 'Governorate';
}
