import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/category_labels.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/result_handler.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../vehicles/presentation/cubit/vehicles_cubit.dart';
import '../../../vehicles/presentation/widgets/vehicle_icon.dart';
import '../../domain/entities/maintenance_plan_entity.dart';
import '../cubit/plans_cubit.dart';
import '../widgets/category_ui.dart';
import 'plan_form_page.dart';

/// خطط الصيانة للعربية النشطة (كل كام كم أو كل كام شهر) + قوالب جاهزة.
class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  String _interval(BuildContext context, MaintenancePlanEntity p) {
    final l10n = context.l10n;
    final fmt = context.fmt;
    return [
      if (p.intervalKm != null) l10n.everyKm(fmt.number(p.intervalKm!)),
      if (p.intervalMonths != null) l10n.everyMonths(p.intervalMonths!),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vehicle = context.watch<VehiclesCubit>().state.active;
    final plansState = context.watch<PlansCubit>().state;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.maintenancePlans)),
      floatingActionButton: vehicle == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).pushNamed(
                Routes.planForm,
                arguments: PlanFormArgs(vehicleId: vehicle.id),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addPlan),
            ),
      body: Builder(
        builder: (context) {
          if (vehicle == null) {
            return EmptyView(
              icon: Icons.event_repeat_rounded,
              title: l10n.noVehiclesTitle,
              message: l10n.noVehiclesMessage,
            );
          }
          if (plansState.status == DataStatus.loading) return const LoadingView();
          if (plansState.status == DataStatus.failure) return const ErrorView();
          final plans = context.read<PlansCubit>().forVehicle(vehicle.id)
            ..sort((a, b) => a.category.index.compareTo(b.category.index));

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              96,
            ),
            children: [
              // العربية اللي بنخطط لها — سطر واحد هادي فوق القايمة.
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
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
                      child: Text(
                        vehicle.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Card(
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      size: 20,
                      color: scheme.primary,
                    ),
                  ),
                  title: Text(
                    l10n.applyTemplates,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(l10n.applyTemplatesHint),
                  onTap: () async {
                    final ok = await runResult(
                      context,
                      () => context.read<PlansCubit>().applyTemplates(vehicle),
                    );
                    if (ok && context.mounted) {
                      context.showMessage(l10n.templatesApplied);
                    }
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (plans.isEmpty)
                SizedBox(
                  height: 260,
                  child: EmptyView(
                    icon: Icons.event_repeat_rounded,
                    title: l10n.noPlansTitle,
                    message: l10n.noPlansMessage,
                  ),
                ),
              for (final p in plans)
                Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    minVerticalPadding: AppSpacing.sm,
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: scheme.primary.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      ),
                      child: Icon(p.category.icon, size: 20, color: scheme.primary),
                    ),
                    title: Text(
                      p.category.label(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(_interval(context, p)),
                    onTap: () => Navigator.of(context).pushNamed(
                      Routes.planForm,
                      arguments: PlanFormArgs(vehicleId: vehicle.id, plan: p),
                    ),
                    trailing: IconButton(
                      tooltip: l10n.delete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () async {
                        final cubit = context.read<PlansCubit>();
                        final ok = await confirmDialog(
                          context,
                          title: l10n.deletePlanTitle,
                          message: l10n.deletePlanMessage(p.category.label(l10n)),
                          confirmLabel: l10n.delete,
                        );
                        if (!ok || !context.mounted) return;
                        await runResult(context, () => cubit.delete(p));
                      },
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
