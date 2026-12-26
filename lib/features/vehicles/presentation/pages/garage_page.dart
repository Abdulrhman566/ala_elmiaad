import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/sync_banner.dart';
import '../../domain/entities/vehicle_entity.dart';
import '../cubit/vehicles_cubit.dart';
import '../widgets/vehicle_icon.dart';

/// "الجراج": كل العربيات، التبديل بينها، وإضافة عربية.
class GaragePage extends StatelessWidget {
  const GaragePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.myGarage)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed(Routes.vehicleForm),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addVehicle),
      ),
      body: Column(
        children: [
          const SyncBanner(),
          Expanded(
            child: BlocBuilder<VehiclesCubit, VehiclesState>(
              builder: (context, state) {
                if (state.status == DataStatus.loading) {
                  return const LoadingView();
                }
                if (state.status == DataStatus.failure) return const ErrorView();
                if (state.vehicles.isEmpty) {
                  return EmptyView(
                    icon: Icons.garage_rounded,
                    title: l10n.noVehiclesTitle,
                    message: l10n.noVehiclesMessage,
                    actionLabel: l10n.addVehicle,
                    onAction: () =>
                        Navigator.of(context).pushNamed(Routes.vehicleForm),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                    96,
                  ),
                  itemCount: state.vehicles.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, i) {
                    final vehicle = state.vehicles[i];
                    return _VehicleCard(
                      vehicle: vehicle,
                      isActive: vehicle.id == state.activeId,
                      onMakeActive: () =>
                          context.read<VehiclesCubit>().select(vehicle.id),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  const _VehicleCard({
    required this.vehicle,
    required this.isActive,
    required this.onMakeActive,
  });

  final VehicleEntity vehicle;
  final bool isActive;
  final VoidCallback onMakeActive;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final plate = vehicle.plate;

    return Card(
      child: InkWell(
        onTap: () => Navigator.of(context)
            .pushNamed(Routes.vehicleDetails, arguments: vehicle.id),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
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
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${vehicle.year} · '
                      '${context.fmt.km(vehicle.odometerKm)}'
                      '${plate == null || plate.isEmpty ? '' : ' · $plate'}',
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
              if (isActive)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.activeVehicle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                )
              else
                TextButton(
                  onPressed: onMakeActive,
                  child: Text(l10n.makeActive),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
