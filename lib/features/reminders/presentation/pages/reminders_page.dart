import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../maintenance/presentation/pages/log_maintenance_page.dart';
import '../../../maintenance/presentation/widgets/category_ui.dart';
import '../../../vehicles/presentation/cubit/vehicles_cubit.dart';
import '../../../vehicles/presentation/widgets/odometer_dialog.dart';
import '../../../vehicles/presentation/widgets/vehicle_icon.dart';
import '../../domain/entities/reminder_view.dart';
import '../cubit/reminders_cubit.dart';
import '../widgets/reminder_ui.dart';

/// تاب التذكيرات: مرتّبة بالأولوية، وتحديث العداد يدوياً بيعيد الحساب.
class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  ReminderStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vehicles = context.watch<VehiclesCubit>().state;
    final reminders = context.watch<RemindersCubit>().state;
    final vehicle = vehicles.active;

    if (reminders.status == DataStatus.loading) return const LoadingView();
    if (reminders.status == DataStatus.failure) return const ErrorView();
    if (vehicle == null) {
      return EmptyView(
        icon: Icons.notifications_off_outlined,
        title: l10n.noVehiclesTitle,
        message: l10n.noVehiclesMessage,
        actionLabel: l10n.addVehicle,
        onAction: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
      );
    }

    final all = reminders.forVehicle(vehicle.id);
    final shown =
        all.where((v) => _filter == null || v.status == _filter).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        96,
      ),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(vehicle.type.icon, size: 20, color: scheme.primary),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicle.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.odometerNow(context.fmt.km(vehicle.odometerKm)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 40)),
                  onPressed: () => showOdometerDialog(context, vehicle),
                  icon: const Icon(Icons.speed_rounded, size: 18),
                  label: Text(l10n.update),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            ChoiceChip(
              label: Text(l10n.allCategories),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            for (final s in ReminderStatus.values.reversed)
              ChoiceChip(
                avatar: Icon(s.icon, size: 18, color: s.color),
                label: Text(s.label(context)),
                selected: _filter == s,
                onSelected: (_) => setState(() => _filter = s),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (all.isEmpty)
          SizedBox(
            height: 320,
            child: EmptyView(
              icon: Icons.notifications_none_rounded,
              title: l10n.noRemindersTitle,
              message: l10n.noRemindersMessage,
              actionLabel: l10n.maintenancePlans,
              onAction: () => Navigator.of(context).pushNamed(Routes.plans),
            ),
          )
        else if (shown.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Center(child: Text(l10n.noRemindersInFilter)),
          ),
        for (final v in shown) _ReminderTile(view: v),
      ],
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({required this.view});

  final ReminderView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final enabled = view.reminder.enabled;

    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: view.status.color.withValues(alpha: 0.16),
                    foregroundColor: view.status.color,
                    child: Icon(view.plan.category.icon, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          view.plan.category.label(l10n),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          remainingText(context, view),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  if (enabled) StatusChip(status: view.status),
                ],
              ),
              const Divider(height: AppSpacing.lg),
              Row(
                children: [
                  Switch(
                    value: enabled,
                    onChanged: (value) async {
                      final cubit = context.read<RemindersCubit>();
                      await runResult(context, () => cubit.setEnabled(view, value));
                    },
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    l10n.reminderOn,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed(
                      Routes.logMaintenance,
                      arguments: LogMaintenanceArgs(
                        vehicleId: view.vehicle.id,
                        category: view.plan.category,
                      ),
                    ),
                    icon: const Icon(Icons.done_all_rounded, size: 18),
                    label: Text(l10n.markDone),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
