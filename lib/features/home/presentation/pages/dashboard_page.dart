import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/utils/ui_texts.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../maintenance/domain/entities/maintenance_entry_entity.dart';
import '../../../maintenance/domain/services/maintenance_stats.dart';
import '../../../maintenance/presentation/cubit/maintenance_cubit.dart';
import '../../../maintenance/presentation/widgets/category_ui.dart';
import '../../../map/presentation/pages/service_centers_page.dart';
import '../../../reminders/domain/entities/reminder_view.dart';
import '../../../reminders/presentation/cubit/reminders_cubit.dart';
import '../../../reminders/presentation/widgets/reminder_ui.dart';
import '../../../vehicles/presentation/cubit/vehicles_cubit.dart';
import '../../../vehicles/presentation/widgets/vehicle_switcher.dart';

/// الرئيسية: كارت العربية، شريط الحالات، تكلفة الشهر، الصيانة الجاية،
/// آخر صيانة، وزرارين سريعين.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    final texts = UiTexts.of(context);
    final vehicles = context.watch<VehiclesCubit>().state;
    final reminders = context.watch<RemindersCubit>().state;
    final maintenance = context.watch<MaintenanceCubit>().state;

    if (vehicles.status == DataStatus.loading) return const LoadingView();
    if (vehicles.status == DataStatus.failure) return const ErrorView();
    final vehicle = vehicles.active;
    if (vehicle == null) {
      return EmptyView(
        icon: Icons.directions_car_filled_outlined,
        title: l10n.noVehiclesTitle,
        message: l10n.noVehiclesMessage,
        actionLabel: l10n.addVehicle,
        onAction: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
      );
    }

    final entries = maintenance.entries
        .where((e) => e.vehicleId == vehicle.id)
        .toList();
    final latest = MaintenanceStats.latest(entries);
    final monthCost = MaintenanceStats.totalForMonth(entries, DateTime.now());
    final upcoming = reminders
        .forVehicle(vehicle.id)
        .where((v) => v.reminder.enabled)
        .take(2)
        .toList();

    return RefreshIndicator(
      onRefresh: () async => context.read<RemindersCubit>().refresh(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          96,
        ),
        children: [
          const VehicleSwitcher(),
          const SizedBox(height: AppSpacing.md),
          _StatusStrip(
            ok: reminders.count(vehicle.id, ReminderStatus.ok),
            soon: reminders.count(vehicle.id, ReminderStatus.soon),
            late: reminders.count(vehicle.id, ReminderStatus.late),
          ),
          const SizedBox(height: AppSpacing.sm),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _MetricCard(
                    icon: Icons.payments_rounded,
                    label: l10n.thisMonthCost,
                    value: fmt.money(monthCost),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MetricCard(
                    icon: Icons.receipt_long_rounded,
                    label: l10n.statRecords,
                    value: fmt.number(entries.length),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionTitle(
            title: l10n.upcomingMaintenance,
            actionLabel: upcoming.isEmpty ? null : texts.showAll,
            onAction: () => Navigator.of(context).pushNamed(Routes.plans),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (upcoming.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_repeat_rounded),
                title: Text(l10n.noRemindersTitle),
                subtitle: Text(l10n.noRemindersMessage),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).pushNamed(Routes.plans),
              ),
            )
          else
            for (final view in upcoming) _ReminderCard(view: view),
          const SizedBox(height: AppSpacing.lg),
          _SectionTitle(title: l10n.lastMaintenance),
          const SizedBox(height: AppSpacing.sm),
          _LastServiceCard(entry: latest),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(Routes.logMaintenance),
                  icon: const Icon(Icons.build_rounded, size: 20),
                  label: Text(
                    texts.logService,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ServiceCentersScreen(),
                    ),
                  ),
                  icon: const Icon(
                    Icons.store_mall_directory_rounded,
                    size: 20,
                  ),
                  label: Text(
                    texts.centers,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// شريط الحالات: سليم / قريب / متأخر في كارت واحد بدل تلات كروت.
class _StatusStrip extends StatelessWidget {
  const _StatusStrip({
    required this.ok,
    required this.soon,
    required this.late,
  });

  final int ok;
  final int soon;
  final int late;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          children: [
            _StatusCell(count: ok, status: ReminderStatus.ok),
            const SizedBox(height: 36, child: VerticalDivider(width: 1)),
            _StatusCell(count: soon, status: ReminderStatus.soon),
            const SizedBox(height: 36, child: VerticalDivider(width: 1)),
            _StatusCell(count: late, status: ReminderStatus.late),
          ],
        ),
      ),
    );
  }
}

class _StatusCell extends StatelessWidget {
  const _StatusCell({required this.count, required this.status});

  final int count;
  final ReminderStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(status.icon, size: 18, color: status.color),
              const SizedBox(width: AppSpacing.xs + 2),
              Text(
                context.fmt.number(count),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            status.label(context),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// كارت رقم واحد (تكلفة الشهر / عدد السجلات).
class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: AppSpacing.sm),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                maxLines: 1,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// كارت تذكير: الحالة + المتبقي + شريط تقدّم بيوضّح قرب الميعاد.
class _ReminderCard extends StatelessWidget {
  const _ReminderCard({required this.view});

  final ReminderView view;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final status = view.status;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: status.color.withValues(alpha: 0.16),
                  foregroundColor: status.color,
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
                StatusChip(status: status),
              ],
            ),
            const SizedBox(height: AppSpacing.md - AppSpacing.xs),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _progressFor(view),
                minHeight: 6,
                backgroundColor: status.color.withValues(alpha: 0.14),
                color: status.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// نسبة التقدّم ناحية الميعاد الجاي (0 = لسه فاضل، 1 = وصلنا).
double _progressFor(ReminderView view) {
  final kmLeft = view.kmLeft;
  final intervalKm = view.plan.intervalKm;
  if (kmLeft != null && intervalKm != null && intervalKm > 0) {
    return (1 - kmLeft / intervalKm).clamp(0.0, 1.0).toDouble();
  }
  final daysLeft = view.daysLeft;
  final intervalMonths = view.plan.intervalMonths;
  if (daysLeft != null && intervalMonths != null && intervalMonths > 0) {
    return (1 - daysLeft / (intervalMonths * 30)).clamp(0.0, 1.0).toDouble();
  }
  return 0;
}

class _LastServiceCard extends StatelessWidget {
  const _LastServiceCard({required this.entry});

  final MaintenanceEntryEntity? entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = context.l10n;
    final fmt = context.fmt;
    final last = entry;

    if (last == null) {
      return Card(
        child: ListTile(
          leading: const Icon(Icons.build_circle_outlined),
          title: Text(l10n.noHistoryTitle),
          subtitle: Text(l10n.noHistoryMessage),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.of(context).pushNamed(Routes.logMaintenance),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: scheme.primary.withValues(alpha: 0.12),
              foregroundColor: scheme.primary,
              child: Icon(last.category.icon, size: 20),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    last.category.label(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${fmt.date(last.date)} · ${fmt.km(last.odometerKm)}',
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
            Text(
              fmt.money(last.cost),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.actionLabel, this.onAction});

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (actionLabel != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}
