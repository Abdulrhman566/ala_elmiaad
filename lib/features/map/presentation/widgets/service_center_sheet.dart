import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/utils/phone_launcher.dart';
import '../../../../core/utils/ui_texts.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/governorates.dart';

/// شيت تفاصيل المركز: الرقم ظاهر، والضغط عليه بيفتح الاتصال على طول،
/// وجنبه زرار اتجاهات بيفتح جوجل ماب.
///
/// مستخدم في الخريطة وفي صفحة مراكز الصيانة — مكان واحد بدل نسختين.
Future<void> showServiceCenterSheet(
  BuildContext context,
  ServiceCenterEntity center, {
  double? distanceMeters,
}) {
  final texts = UiTexts.of(context);
  final languageCode = Localizations.localeOf(context).languageCode;

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;
      final phone = center.phone;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Icon(
                      center.supportsCars
                          ? Icons.car_repair_rounded
                          : Icons.two_wheeler_rounded,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          center.name,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          center.address.isEmpty
                              ? governorateName(center.governorateCode, languageCode)
                              : center.address,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _MiniTag(
                    icon: Icons.place_rounded,
                    label: governorateName(center.governorateCode, languageCode),
                  ),
                  if (distanceMeters != null)
                    _MiniTag(
                      icon: Icons.near_me_rounded,
                      label: sheetContext.l10n.distanceKm(
                        (distanceMeters / 1000).toStringAsFixed(1),
                      ),
                    ),
                  if (center.supportsCars)
                    _MiniTag(
                      icon: Icons.directions_car_rounded,
                      label: sheetContext.l10n.vehicleCar,
                    ),
                  if (center.supportsMotorcycles)
                    _MiniTag(
                      icon: Icons.two_wheeler_rounded,
                      label: sheetContext.l10n.vehicleMotorcycle,
                    ),
                  if (center.isSample)
                    _MiniTag(
                      icon: Icons.science_rounded,
                      label: texts.sampleData,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (center.isSample)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Text(
                    texts.sampleNote,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              if (phone != null)
                FilledButton.icon(
                  onPressed: () => callNumber(sheetContext, phone),
                  icon: const Icon(Icons.call_rounded),
                  label: Text(texts.callNumber(phone)),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton.icon(
                      onPressed: null,
                      icon: const Icon(Icons.call_rounded),
                      label: Text(texts.phoneMissing),
                    ),
                    if (!center.isSample)
                      TextButton.icon(
                        onPressed: () => openWebSearch(
                          sheetContext,
                          '${center.name} ${governorateName(center.governorateCode, languageCode)} رقم تليفون',
                        ),
                        icon: const Icon(Icons.search_rounded),
                        label: Text(texts.searchNumber),
                      ),
                  ],
                ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => openDirections(
                  sheetContext,
                  center.latitude,
                  center.longitude,
                ),
                icon: const Icon(Icons.directions_rounded),
                label: Text(texts.directions),
              ),
              const SizedBox(height: AppSpacing.md),
              // حقوق OpenStreetMap (رخصة ODbL) — لازم تفضل ظاهرة مع بيانات المركز.
              InkWell(
                onTap: () => openExternalUrl(
                  sheetContext,
                  'https://www.openstreetmap.org/copyright',
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    texts.osmAttribution,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
