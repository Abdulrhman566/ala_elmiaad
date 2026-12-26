import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/widgets/sync_banner.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/widgets/language_switch_button.dart';
import '../../../home/presentation/pages/dashboard_page.dart';
import '../../../maintenance/presentation/pages/history_page.dart';
import '../../../map/presentation/pages/map_page.dart';
import '../../../map/presentation/pages/service_centers_page.dart';
import '../../../reminders/presentation/pages/reminders_page.dart';
import '../cubit/vehicles_cubit.dart';
import '../widgets/odometer_dialog.dart';

/// هيكل الرئيسية: 5 تابات (الرئيسية، السجل، التذكيرات، المراكز، الخريطة)
/// + زرار إضافة.
class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  static const int _mapTab = 4;
  static const int _centersTab = 3;

  int _index = 0;
  bool _mapOpened = false; // الخريطة بتتبني أول ما نفتحها (إذن الموقع بيتطلب وقتها)

  void _showAddMenu() {
    final l10n = context.l10n;
    final vehicle = context.read<VehiclesCubit>().state.active;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (vehicle != null) ...[
              ListTile(
                leading: const Icon(Icons.build_rounded),
                title: Text(l10n.logMaintenance),
                onTap: () {
                  Navigator.of(ctx).pop();
                  Navigator.of(context).pushNamed(Routes.logMaintenance);
                },
              ),
              ListTile(
                leading: const Icon(Icons.speed_rounded),
                title: Text(l10n.updateOdometer),
                onTap: () {
                  Navigator.of(ctx).pop();
                  showOdometerDialog(context, vehicle);
                },
              ),
            ],
            ListTile(
              leading: const Icon(Icons.directions_car_rounded),
              title: Text(l10n.addVehicle),
              onTap: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pushNamed(Routes.vehicleForm);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tabs = <({IconData icon, IconData selectedIcon, String label})>[
      (icon: Icons.home_outlined, selectedIcon: Icons.home_rounded, label: l10n.tabHome),
      (icon: Icons.history_outlined, selectedIcon: Icons.history_rounded, label: l10n.tabHistory),
      (icon: Icons.notifications_outlined, selectedIcon: Icons.notifications_rounded, label: l10n.tabReminders),
      (icon: Icons.storefront_outlined, selectedIcon: Icons.storefront_rounded, label: _centersLabel(context)),
      (icon: Icons.map_outlined, selectedIcon: Icons.map_rounded, label: l10n.tabMap),
    ];
    final showFab = _index != _mapTab && _index != _centersTab;

    return Scaffold(
      appBar: AppBar(
        title: Text(tabs[_index.clamp(0, tabs.length - 1)].label),
        actions: [
          const LanguageSwitchButton(),
          PopupMenuButton<String>(
            tooltip: l10n.myGarage,
            icon: const Icon(Icons.more_vert_rounded),
            onSelected: (value) {
              switch (value) {
                case 'garage':
                  Navigator.of(context).pushNamed(Routes.garage);
                case 'plans':
                  Navigator.of(context).pushNamed(Routes.plans);
                case 'logout':
                  context.read<AuthBloc>().add(const LogoutRequested());
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'garage',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.garage_rounded),
                  title: Text(l10n.myGarage),
                ),
              ),
              PopupMenuItem<String>(
                value: 'plans',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event_repeat_rounded),
                  title: Text(l10n.maintenancePlans),
                ),
              ),
              PopupMenuItem<String>(
                value: 'logout',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.logout_rounded),
                  title: Text(l10n.logout),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          const SyncBanner(),
          Expanded(
            child: IndexedStack(
              index: _index,
              children: [
                const DashboardPage(),
                const HistoryPage(),
                const RemindersPage(),
                const ServiceCentersView(),
                _mapOpened ? const MapPage() : const SizedBox.shrink(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: showFab
          ? FloatingActionButton(
              tooltip: l10n.addNew,
              onPressed: _showAddMenu,
              child: const Icon(Icons.add_rounded),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() {
          _index = i;
          if (i == _mapTab) _mapOpened = true;
        }),
        destinations: [
          for (final t in tabs)
            NavigationDestination(
              icon: Icon(t.icon),
              selectedIcon: Icon(t.selectedIcon),
              label: t.label,
            ),
        ],
      ),
    );
  }

  /// اسم تاب المراكز — مش في arb عشان نضيف تاب جديد من غير gen-l10n.
  String _centersLabel(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar'
        ? 'المراكز'
        : 'Centers';
  }
}
