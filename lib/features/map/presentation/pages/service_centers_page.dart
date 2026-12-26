import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/utils/phone_launcher.dart';
import '../../../../core/utils/ui_texts.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/governorates.dart';
import '../cubit/map_cubit.dart';
import '../widgets/service_center_sheet.dart';

/// شاشة كاملة (بـ AppBar) — بتتفتح من الرئيسية.
class ServiceCentersScreen extends StatelessWidget {
  const ServiceCentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(UiTexts.of(context).centers)),
      body: const ServiceCentersView(),
    );
  }
}

/// محتوى الشاشة من غير AppBar — بيتحط جوه تاب «المراكز» في الهيكل.
class ServiceCentersView extends StatefulWidget {
  const ServiceCentersView({super.key});

  @override
  State<ServiceCentersView> createState() => _ServiceCentersViewState();
}

class _ServiceCentersViewState extends State<ServiceCentersView> {
  final TextEditingController _search = TextEditingController();
  String _query = '';
  String? _governorate;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _matches(
    ServiceCenterEntity center,
    MapState state,
    String languageCode,
  ) {
    if (state.type == VehicleType.car && !center.supportsCars) return false;
    if (state.type == VehicleType.motorcycle && !center.supportsMotorcycles) {
      return false;
    }
    if (_governorate != null && center.governorateCode != _governorate) {
      return false;
    }
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return center.name.toLowerCase().contains(q) ||
        center.address.toLowerCase().contains(q) ||
        governorateName(center.governorateCode, 'ar').contains(q) ||
        governorateName(center.governorateCode, 'en').toLowerCase().contains(q);
  }

  /// بيرتّب المراكز: المحافظة الأول، وجوه المحافظة اللي ليه رقم قبل اللي
  /// من غير رقم، وبعدها الأقرب لو الموقع معروف.
  List<Object> _buildRows(List<ServiceCenterEntity> centers, MapState state) {
    final grouped = <String, List<ServiceCenterEntity>>{};
    for (final center in centers) {
      final key = center.governorateCode ?? '';
      grouped.putIfAbsent(key, () => []).add(center);
    }
    final codes = grouped.keys.toList()
      ..sort((a, b) => governorateOrder(a).compareTo(governorateOrder(b)));
    final rows = <Object>[];
    for (final code in codes) {
      final list = grouped[code]!;
      list.sort((a, b) {
          final byPhone =
              (a.phone == null ? 1 : 0).compareTo(b.phone == null ? 1 : 0);
          if (byPhone != 0) return byPhone;
          final da = state.distanceTo(a);
          final db = state.distanceTo(b);
          if (da != null && db != null) return da.compareTo(db);
          return a.name.compareTo(b.name);
      });
      rows.add(code);
      rows.addAll(list);
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final texts = UiTexts.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);

    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        if (state.status == DataStatus.loading) return const LoadingView();
        if (state.status == DataStatus.failure) {
          return ErrorView(onRetry: () => context.read<MapCubit>().retryLoad());
        }
        final cubit = context.read<MapCubit>();
        final centers = state.centers
            .where((center) => _matches(center, state, languageCode))
            .toList();
        final rows = _buildRows(centers, state);
        final governorateChips = egyptGovernorates
            .where((g) => state.centers.any((c) => c.governorateCode == g.code))
            .toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: TextField(
                controller: _search,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: context.l10n.searchCenters,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _search.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                    child: FilterChip(
                      label: Text(texts.allGovernorates),
                      selected: _governorate == null,
                      onSelected: (_) => setState(() => _governorate = null),
                    ),
                  ),
                  for (final g in governorateChips)
                    Padding(
                      padding:
                          const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                      child: FilterChip(
                        label: Text(g.name(languageCode)),
                        selected: _governorate == g.code,
                        onSelected: (selected) => setState(
                          () => _governorate = selected ? g.code : null,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  FilterChip(
                    avatar: const Icon(Icons.directions_car_rounded, size: 18),
                    label: Text(context.l10n.vehicleCar),
                    selected: state.type == VehicleType.car,
                    onSelected: (value) =>
                        cubit.setType(value ? VehicleType.car : null),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilterChip(
                    avatar: const Icon(Icons.two_wheeler_rounded, size: 18),
                    label: Text(context.l10n.vehicleMotorcycle),
                    selected: state.type == VehicleType.motorcycle,
                    onSelected: (value) =>
                        cubit.setType(value ? VehicleType.motorcycle : null),
                  ),
                ],
              ),
            ),
            Expanded(
              child: rows.isEmpty
                  ? EmptyView(
                      icon: Icons.store_mall_directory_outlined,
                      title: context.l10n.noCentersFound,
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.sm,
                        AppSpacing.md,
                        96,
                      ),
                      itemCount: rows.length,
                      itemBuilder: (context, index) {
                        final row = rows[index];
                        if (row is String) {
                          final count = centers
                              .where((c) => (c.governorateCode ?? '') == row)
                              .length;
                          return _GovernorateHeader(
                            title: governorateName(row, languageCode),
                            count: texts.centersCount(count),
                          );
                        }
                        final center = row as ServiceCenterEntity;
                        return _CenterCard(
                          center: center,
                          distanceMeters: state.distanceTo(center),
                        );
                      },
                    ),
            ),
            Container(
              width: double.infinity,
              color:
                  theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_governorate == null && _query.isEmpty) ...[
                    Text(
                      texts.dataNote,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                  // حقوق OpenStreetMap: شرط رخصة ODbL إنها تفضل ظاهرة مع البيانات.
                  InkWell(
                    onTap: () => openExternalUrl(
                      context,
                      'https://www.openstreetmap.org/copyright',
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 13,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Flexible(
                            child: Text(
                              texts.osmAttribution,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GovernorateHeader extends StatelessWidget {
  const _GovernorateHeader({required this.title, required this.count});

  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, AppSpacing.md, 0, AppSpacing.sm),
      child: Row(
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Divider(color: theme.colorScheme.outlineVariant)),
          const SizedBox(width: AppSpacing.sm),
          Text(
            count,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterCard extends StatelessWidget {
  const _CenterCard({required this.center, this.distanceMeters});

  final ServiceCenterEntity center;
  final double? distanceMeters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final texts = UiTexts.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final phone = center.phone;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: () => showServiceCenterSheet(
          context,
          center,
          distanceMeters: distanceMeters,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    ),
                    child: Icon(
                      center.supportsCars
                          ? Icons.car_repair_rounded
                          : Icons.two_wheeler_rounded,
                      color: scheme.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          center.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          center.address.isEmpty
                              ? governorateName(center.governorateCode, languageCode)
                              : center.address,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          children: [
                            if (distanceMeters != null) ...[
                              Icon(
                                Icons.near_me_rounded,
                                size: 13,
                                color: scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                context.l10n.distanceKm(
                                  (distanceMeters! / 1000).toStringAsFixed(1),
                                ),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                            if (center.isSample)
                              Container(
                                margin: const EdgeInsetsDirectional.only(start: 6),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.secondary.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  texts.sampleData,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurface,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              if (phone != null)
                FilledButton.tonalIcon(
                  onPressed: () => callNumber(context, phone),
                  icon: const Icon(Icons.call_rounded, size: 20),
                  label: Text(
                    phone,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                )
              else
                Row(
                  children: [
                    Icon(
                      Icons.call_rounded,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      texts.phoneMissing,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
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
