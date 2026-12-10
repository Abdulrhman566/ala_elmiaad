import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../error/error_localizer.dart';
import '../theme/app_spacing.dart';
import '../error/result.dart';
import 'confirm_dialog.dart';
import '../utils/l10n_extension.dart';

/// بيرجع true لو العملية نجحت، وإلا بيعرض الخطأ ويرجع false.
bool handleResult(BuildContext context, Result<void> result) {
  if (result case Err<void>(:final failure)) {
    context.showMessage(failure.key.message(context.l10n));
    return false;
  }
  return true;
}

/// بيشغّل عملية حفظ أو مسح وبيرجع true لو نجحت.
///
/// الفرق عن [handleResult] إن ده بيمسك كل حاجة: أي استثناء بيطلع من العملية،
/// وأي انتظار أطول من [timeout]، بيتحوّل لرسالة فيها **نص الخطأ الكامل**
/// (مش نوعه بس) وبيتطبع في الـ console بالـ stack، علشان أي خطأ يبان فوراً
/// بدل ما الشاشة تفضل معلّقة أو الرسالة تفضل مبهمة.
Future<bool> runResult(
  BuildContext context,
  Future<Result<void>> Function() action, {
  Duration timeout = const Duration(seconds: 12),
}) async {
  final Result<void> result;
  try {
    result = await action().timeout(timeout);
  } on TimeoutException catch (error, stack) {
    debugPrint('[runResult] TimeoutException after $timeout: $error\n$stack');
    if (context.mounted) {
      await showErrorDialog(
        context,
        title: 'TimeoutException',
        message: '${context.l10n.errNetwork} (timeout: $timeout)',
        details: '$error\n\n$stack',
      );
    }
    return false;
  } catch (error, stack) {
    debugPrint('[runResult] ${error.runtimeType}: $error\n$stack');
    if (context.mounted) {
      await showErrorDialog(
        context,
        title: '${error.runtimeType}',
        message: context.l10n.errUnknown,
        details: '$error\n\n$stack',
      );
    }
    return false;
  }

  if (result case Err<void>(:final failure)) {
    debugPrint(
      '[runResult] Err ${failure.key.name}: ${failure.debugMessage ?? '(no details)'}',
    );
    if (context.mounted) {
      await showErrorDialog(
        context,
        title: failure.key.name,
        message: failure.key.message(context.l10n),
        details: failure.debugMessage,
      );
    }
    return false;
  }
  return true;
}

/// بيعرض الخطأ كامل على الشاشة في نص يتحدد ويتنسخ (مش SnackBar بيختفي).
Future<void> showErrorDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? details,
}) async {
  final text = details?.trim() ?? '';
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            if (text.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: Theme.of(ctx).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SelectableText(
                  text,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (text.isNotEmpty)
          TextButton(
            onPressed: () => Clipboard.setData(ClipboardData(text: text)),
            child: const Text('نسخ'),
          ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('تمام'),
        ),
      ],
    ),
  );
}
