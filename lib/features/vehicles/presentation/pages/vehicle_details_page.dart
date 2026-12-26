import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../maintenance/domain/services/maintenance_stats.dart';
import '../../../maintenance/presentation/cubit/maintenance_cubit.dart';
import '../../../maintenance/presentation/cubit/plans_cubit.dart';
import '../../../reminders/domain/entities/reminder_view.dart';
import '../../../reminders/presentation/cubit/reminders_cubit.dart';
import '../cubit/vehicles_cubit.dart';
import '../widgets/odometer_dialog.dart';
import '../widgets/vehicle_icon.dart';

class VehicleDetailsPage extends StatelessWidget {
  const VehicleDetailsPage({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final vehicles = context.watch<VehiclesCubit>().state;
    final matches = vehicles.vehicles.where((v) => v.id == vehicleId);
    if (matches.isEmpty) {
      return Scaffold(appBar: AppBar(), body: const SizedBox.shrink());
    }
    final vehicle = matches.first;
    final entries = context
        .watch<MaintenanceCubit>()
        .state
        .entries
        .where((e) => e.vehicleId == vehicleId)
        .toList();
    final plans = context.watch<PlansCubit>().forVehicle(vehicleId);
    final reminders = context.watch<RemindersCubit>().state;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(vehicle.displayName),
        actions: [
          IconButton(
            tooltip: l10n.edit,
            icon: const Icon(Icons.edit_rounded),
            onPressed: () =>
                Navigator.of(context)
                    .pushNamed(Routes.vehicleForm, arguments: vehicle),
          ),
          IconButton(
            tooltip: l10n.delete,
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () async {
              final cubit = context.read<VehiclesCubit>();
              final ok = await confirmDialog(
                context,
                title: l10n.deleteVehicleTitle,
                message: l10n.deleteVehicleMessage(vehicle.displayName),
                confirmLabel: l10n.delete,
              );
              if (!ok || !context.mounted) return;
              final deleted = await runResult(
                context,
                () => cubit.delete(vehicle),
              );
              if (context.mounted && deleted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.lg,
        ),
        children: [
          // كارت العربية: أيقونة في مربع ملوّن + الاسم + العداد في سطر واضح.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: scheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                        ),
                        child: Icon(vehicle.type.icon, color: scheme.primary),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              vehicle.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${vehicle.typeLabel(context)} · ${vehicle.year}'
                              '${vehicle.plate == null ? '' : ' · ${vehicle.plate}'}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: AppSpacing.lg),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.currentOdometer,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                fmt.km(vehicle.odometerKm),
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      FilledButton.tonalIcon(
                        onPressed: () => showOdometerDialog(context, vehicle),
                        icon: const Icon(Icons.speed_rounded, size: 18),
                        label: Text(l10n.updateOdometer),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 44),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _StatRow(
            items: [
              (
                label: l10n.statRecords,
                value: fmt.number(entries.length),
                color: null,
              ),
              (
                label: l10n.statPlans,
                value: fmt.number(plans.length),
                color: null,
              ),
              (
                label: l10n.statTotalCost,
                value: fmt.money(MaintenanceStats.total(entries)),
                color: null,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.statusSummary,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _StatRow(
            items: [
              (
                label: l10n.statusLate,
                value: fmt.number(
                  reminders.count(vehicleId, ReminderStatus.late),
                ),
                color: AppColors.statusLate,
              ),
              (
                label: l10n.statusSoon,
                value: fmt.number(
                  reminders.count(vehicleId, ReminderStatus.soon),
                ),
                color: AppColors.statusSoon,
              ),
              (
                label: l10n.statusOk,
                value: fmt.number(
                  reminders.count(vehicleId, ReminderStatus.ok),
                ),
                color: AppColors.statusOk,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: () {
              context.read<VehiclesCubit>().select(vehicleId);
              Navigator.of(context).pushNamed(Routes.logMaintenance);
            },
            icon: const Icon(Icons.build_rounded, size: 20),
            label: Text(l10n.logMaintenance),
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton.icon(
            onPressed: () {
              context.read<VehiclesCubit>().select(vehicleId);
              Navigator.of(context).pushNamed(Routes.plans);
            },
            icon: const Icon(Icons.event_repeat_rounded, size: 20),
            label: Text(l10n.maintenancePlans),
          ),
        ],
      ),
    );
  }
}

/// صف أرقام في كارت واحد بدل كروت صغيرة متكررة.
class _StatRow extends StatelessWidget {
  const _StatRow({required this.items});

  final List<({String label, String value, Color? color})> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                const SizedBox(height: 34, child: VerticalDivider(width: 1)),
              Expanded(
                child: Column(
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        items[i].value,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: items[i].color,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
