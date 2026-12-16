abstract final class Routes {
  static const String root = '/';

  /// شاشة البداية (splash). الراوتر بيفتحها على `/`.
  static const String splash = '/splash';

  /// البوابة اللي بتقرر: تسجيل الدخول ولا الرئيسية، حسب حالة AuthBloc.
  static const String authGate = '/auth-gate';

  static const String login = '/login';
  static const String signup = '/signup';
  static const String garage = '/garage';
  static const String vehicleForm = '/vehicle-form';
  static const String vehicleDetails = '/vehicle-details';
  static const String logMaintenance = '/log-maintenance';
  static const String plans = '/plans';
  static const String planForm = '/plan-form';
}
