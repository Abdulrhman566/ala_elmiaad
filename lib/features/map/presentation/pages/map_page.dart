import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/data_status.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/service_center_entity.dart';
import '../cubit/map_cubit.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> with WidgetsBindingObserver {
  static const LatLng _cairo = LatLng(30.0444, 31.2357);
  static const double _focusZoom = 14;
  static const double _meZoom = 15;

  final MapController _map = MapController();
  final TextEditingController _search = TextEditingController();
  bool _centeredOnMe = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // الطلب بيتبعت بعد أول frame: لو بعتناه أثناء البناء، أول emit بيوصل
    // والـ widget لسه بيتبني.
    final cubit = context.read<MapCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) cubit.requestLocation();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _search.dispose();
    _map.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    // رجع من ديالوج الإذن أو من إعدادات النظام: بنعيد الفحص. لو الإذن بقى
    // مفتوح، الكارت بيختفي والموقع بيتقرأ من غير ما يدوس أي زرار.
    context.read<MapCubit>().refreshAccess();
  }

  void _centerOnMe(MapState state) {
    if (!state.hasPosition) return;
    final target = LatLng(state.userLat!, state.userLng!);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      try {
        _map.move(target, _meZoom);
      } catch (_) {
        // الخريطة لسه ما اتبنتش؛ الزرار تحت بيوصل لنفس المكان.
      }
    });
  }

  void _focus(ServiceCenterEntity c) {
    context.read<MapCubit>().select(c.id);
    _map.move(LatLng(c.latitude, c.longitude), _focusZoom);
    _showSheet(c);
  }

  void _goToMe(MapState state) {
    if (!state.hasPosition) return;
    _map.move(LatLng(state.userLat!, state.userLng!), _meZoom);
  }

  void _showSheet(ServiceCenterEntity c) {
    final l10n = context.l10n;
    final distance = context.read<MapCubit>().state.distanceTo(c);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(c.name, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              _InfoRow(icon: Icons.place_rounded, text: c.address),
              if (c.phone != null)
                _InfoRow(
                  icon: Icons.phone_rounded,
                  text: c.phone!,
                  selectable: true,
                ),
              if (distance != null)
                _InfoRow(
                  icon: Icons.near_me_rounded,
                  text: l10n.distanceKm((distance / 1000).toStringAsFixed(1)),
                ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  if (c.supportsCars)
                    Chip(
                      avatar: const Icon(
                        Icons.directions_car_rounded,
                        size: 18,
                      ),
                      label: Text(l10n.vehicleCar),
                    ),
                  if (c.supportsMotorcycles)
                    Chip(
                      avatar: const Icon(Icons.two_wheeler_rounded, size: 18),
                      label: Text(l10n.vehicleMotorcycle),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<MapCubit, MapState>(
      // أول ما أول قراءة موقع توصل، نقرّب الخريطة عليها مرة واحدة.
      listenWhen: (previous, current) => !_centeredOnMe && current.hasPosition,
      listener: (context, state) {
        _centeredOnMe = true;
        _centerOnMe(state);
      },
      builder: (context, state) {
        if (state.status == DataStatus.loading) return const LoadingView();
        if (state.status == DataStatus.failure) {
          return ErrorView(onRetry: () => context.read<MapCubit>().retryLoad());
        }
        final cubit = context.read<MapCubit>();
        final visible = state.visible;
        final theme = Theme.of(context);
        final notice = _locationNotice(context, state);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                0,
              ),
              child: TextField(
                controller: _search,
                onChanged: cubit.setQuery,
                decoration: InputDecoration(
                  hintText: l10n.searchCenters,
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radius),
                  ),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _search.clear();
                            cubit.setQuery('');
                          },
                        ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  FilterChip(
                    avatar: const Icon(Icons.directions_car_rounded, size: 18),
                    label: Text(l10n.vehicleCar),
                    selected: state.type == VehicleType.car,
                    onSelected: (v) =>
                        cubit.setType(v ? VehicleType.car : null),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilterChip(
                    avatar: const Icon(Icons.two_wheeler_rounded, size: 18),
                    label: Text(l10n.vehicleMotorcycle),
                    selected: state.type == VehicleType.motorcycle,
                    onSelected: (v) =>
                        cubit.setType(v ? VehicleType.motorcycle : null),
                  ),
                ],
              ),
            ),
            if (state.checking) const LinearProgressIndicator(minHeight: 2),
            if (notice != null) notice,
            Expanded(
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _map,
                    options: const MapOptions(
                      initialCenter: _cairo,
                      initialZoom: 10,
                      minZoom: 3,
                      maxZoom: 18,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.ala_emiaad2',
                        maxZoom: 19,
                      ),
                      MarkerLayer(
                        markers: [
                          for (final c in visible)
                            Marker(
                              point: LatLng(c.latitude, c.longitude),
                              width: 46,
                              height: 46,
                              child: GestureDetector(
                                onTap: () => _focus(c),
                                child: Icon(
                                  Icons.place_rounded,
                                  size: 44,
                                  color: c.id == state.selectedId
                                      ? theme.colorScheme.error
                                      : theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          // علامة موقعك بتظهر بمجرد ما تيجي قراءة موقع،
                          // مش مربوطة بحالة الإذن.
                          if (state.hasPosition)
                            Marker(
                              point: LatLng(state.userLat!, state.userLng!),
                              width: 24,
                              height: 24,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    right: AppSpacing.sm,
                    bottom: 2,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface.withValues(
                          alpha: 0.75,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        child: Text(
                          '© OpenStreetMap',
                          style: theme.textTheme.labelSmall,
                        ),
                      ),
                    ),
                  ),
                  if (state.hasPosition)
                    Positioned(
                      left: AppSpacing.md,
                      bottom: AppSpacing.md,
                      child: FloatingActionButton.small(
                        heroTag: 'mapMyLocation',
                        onPressed: () => _goToMe(state),
                        child: const Icon(Icons.my_location_rounded),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 112,
              child: visible.isEmpty
                  ? Center(child: Text(l10n.noCentersFound))
                  : ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      scrollDirection: Axis.horizontal,
                      itemCount: visible.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: AppSpacing.sm),
                      itemBuilder: (context, i) {
                        final c = visible[i];
                        final d = state.distanceTo(c);
                        return SizedBox(
                          width: 240,
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radius,
                              ),
                              onTap: () => _focus(c),
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      c.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    Text(
                                      c.address,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                    if (d != null)
                                      Text(
                                        l10n.distanceKm(
                                          (d / 1000).toStringAsFixed(1),
                                        ),
                                        style: theme.textTheme.labelSmall,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  /// كارت الإشعار: بيظهر بس لما الحالة تتحسم.
  ///
  /// [LocationAccess.unknown] معناها لسه بنسأل أو بنجيب أول قراءة، فمفيش رسالة
  /// رفض — الرسالة اللي بتظهر قبل السؤال هي اللي كانت بتفضل على الشاشة.
  Widget? _locationNotice(BuildContext context, MapState state) {
    final l10n = context.l10n;
    final cubit = context.read<MapCubit>();

    if (state.access == LocationAccess.granted) {
      if (!state.positionFailed) return null;
      return _LocationCard(
        icon: Icons.my_location_rounded,
        message: _MapTexts.positionFailed(
          Localizations.localeOf(context).languageCode == 'ar',
        ),
        actionLabel: l10n.retry,
        busy: state.checking,
        onPressed: cubit.retryLocation,
      );
    }
    if (state.access == LocationAccess.deniedForever) {
      return _LocationCard(
        icon: Icons.location_off_rounded,
        message: l10n.locationDeniedForever,
        actionLabel: l10n.openSettings,
        onPressed: cubit.openAppSettings,
      );
    }
    if (state.access == LocationAccess.serviceDisabled) {
      return _LocationCard(
        icon: Icons.location_off_rounded,
        message: l10n.locationServiceOff,
        actionLabel: l10n.openSettings,
        onPressed: cubit.openLocationSettings,
      );
    }
    if (state.access == LocationAccess.denied) {
      return _LocationCard(
        icon: Icons.location_off_rounded,
        message: l10n.locationDenied,
        actionLabel: l10n.allowLocation,
        busy: state.checking,
        onPressed: cubit.requestLocation,
      );
    }
    return null;
  }
}

/// نصين مش موجودين في ملفات الترجمة، مكتوبين هنا عشان الملف يشتغل لوحده من
/// غير ما تلمس arb. لو عايز تحطهم في الترجمة: ضيف المفتاحين في app_ar.arb
/// و app_en.arb وشغّل flutter gen-l10n، وبعدها استبدل السطور دي بـ l10n.
abstract final class _MapTexts {
  static String positionFailed(bool arabic) => arabic
      ? 'الإذن مأخوذ، بس لسه مفيش قراءة لموقعك. اتأكد إن الـ GPS شغال، وجرّب تقف في مكان مكشوف، وبعدها اضغط إعادة المحاولة.'
      : 'Permission is granted, but there is no position reading yet. Check that GPS is on, try somewhere open, then tap retry.';
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
    this.selectable = false,
  });

  final IconData icon;
  final String text;
  final bool selectable;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: selectable ? SelectableText(text) : Text(text)),
      ],
    ),
  );
}

/// بديل الموقع: شرح + زرار إعادة المحاولة/فتح الإعدادات. البحث اليدوي فوق شغال دايماً.
class _LocationCard extends StatelessWidget {
  const _LocationCard({
    required this.icon,
    required this.message,
    required this.actionLabel,
    required this.onPressed,
    this.busy = false,
  });

  final IconData icon;
  final String message;
  final String actionLabel;
  final Future<void> Function() onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Card(
        margin: EdgeInsets.zero,
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(icon),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              TextButton(
                onPressed: busy ? null : onPressed,
                child: Text(actionLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
