import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/routes.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class SplashShell extends StatefulWidget {
  const SplashShell({super.key, required this.child});

  final Widget child;

  @override
  State<SplashShell> createState() => _SplashShellState();
}

class _SplashShellState extends State<SplashShell>
    with SingleTickerProviderStateMixin {
  static const Duration _minShow = Duration(milliseconds: 1500);
  static const Duration _maxWait = Duration(seconds: 5);
  static const Duration _fadeOut = Duration(milliseconds: 260);

  late final AnimationController _fade;
  late final DateTime _startedAt;
  Timer? _minTimer;
  Timer? _capTimer;
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    _startedAt = DateTime.now();
    _fade = AnimationController(vsync: this, duration: _fadeOut, value: 1);
    _capTimer = Timer(_maxWait, _leave);

    // لو الحالة كانت متحددة قبل ما الشاشة تتبني (فتح سريع من الكاش مثلاً).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onState(context.read<AuthBloc>().state);
    });
  }

  @override
  void dispose() {
    _minTimer?.cancel();
    _capTimer?.cancel();
    _fade.dispose();
    super.dispose();
  }

  /// بيتنادى أول ما حالة الدخول تتحدد (مسجّل / مش مسجّل / خطأ).
  void _onState(AuthState state) {
    if (_leaving) return;
    final settled =
        state is AuthAuthenticated ||
        state is AuthUnauthenticated ||
        state is AuthError;
    if (!settled) return;

    // بنكمل باقي الحد الأدنى بس، ومش بنعيد التايمر لو اتحسب قبل كده.
    if (_minTimer != null) return;
    final remaining = _minShow - DateTime.now().difference(_startedAt);
    _minTimer = Timer(remaining.isNegative ? Duration.zero : remaining, _leave);
  }

  Future<void> _leave() async {
    if (_leaving || !mounted) return;
    _leaving = true;
    _minTimer?.cancel();
    _capTimer?.cancel();

    _fade.reverse();
    await Future<void>.delayed(_fadeOut);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(Routes.authGate);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          current is AuthAuthenticated ||
          current is AuthUnauthenticated ||
          current is AuthError,
      listener: (context, state) => _onState(state),
      child: FadeTransition(opacity: _fade, child: widget.child),
    );
  }
}
