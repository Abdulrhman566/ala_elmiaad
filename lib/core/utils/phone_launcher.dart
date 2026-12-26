import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ui_texts.dart';

/// بتحوّل أي شكل من أشكال الأرقام المصرية لصيغة تصلح لـ tel:.
///
/// "01000926500"      -> "+201000926500"
/// "02 2482 4647"     -> "+20224824647"
/// "00201060503690"   -> "+201060503690"
/// "+20 106 3904731"  -> "+201063904731"
/// "19187" (خط ساخن)  -> "19187" زي ما هو
String? normalizePhoneNumber(String? raw) {
  if (raw == null) return null;
  final first = raw.split(';').first.split(',').first.trim();
  if (first.isEmpty) return null;
  final digits = first.replaceAll(RegExp(r'[^0-9+]'), '');
  if (digits.isEmpty) return null;
  if (digits.startsWith('+')) return digits;
  if (digits.startsWith('00')) return '+${digits.substring(2)}';
  if (digits.startsWith('20') && digits.length >= 11) return '+$digits';
  if (digits.startsWith('0')) return '+20${digits.substring(1)}';
  return digits;
}

/// بتفتح تطبيق الاتصال على الرقم على طول. لو الجهاز مش قادر يفتحه،
/// بتقول للمستخدم كده بدل ما تفشل في صمت.
Future<void> callNumber(BuildContext context, String? raw) async {
  final texts = UiTexts.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final number = normalizePhoneNumber(raw);
  if (number == null) {
    messenger.showSnackBar(SnackBar(content: Text(texts.noPhoneNumber)));
    return;
  }
  var opened = false;
  try {
    opened = await launchUrl(Uri(scheme: 'tel', path: number));
  } catch (_) {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(texts.cannotCall(number))));
  }
}

/// بتفتح جوجل ماب على الاتجاهات من مكان المستخدم للمركز.
Future<void> openDirections(
  BuildContext context,
  double latitude,
  double longitude,
) async {
  final texts = UiTexts.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final uri = Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'destination': '$latitude,$longitude',
    'travelmode': 'driving',
  });
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(texts.cannotOpenLink)));
  }
}

/// بتفتح أي رابط خارجي (صفحة رخصة OpenStreetMap مثلاً).
Future<void> openExternalUrl(BuildContext context, String url) async {
  final texts = UiTexts.of(context);
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(texts.cannotOpenLink)));
  }
}

/// بحث جوجل — بيتستخدم لما المركز ملوش رقم مسجّل، بدل ما نخترع رقم.
Future<void> openWebSearch(BuildContext context, String query) async {
  final texts = UiTexts.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final uri = Uri.https('www.google.com', '/search', {'q': query});
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(texts.cannotOpenLink)));
  }
}
