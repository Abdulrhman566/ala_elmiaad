import 'package:ala_emiaad2/features/splash/presentation/pages/splash_gauge.dart';
import 'package:ala_emiaad2/features/splash/presentation/pages/splash_shell.dart';
import 'package:material_ui/material_ui.dart';



class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashShell(
      child: SplashGauge(), // ← غيّر السطر ده للتصميم اللي يعجبك
    );
  }
}
