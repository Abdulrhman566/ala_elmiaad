import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/locale/locale_cubit.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/l10n_extension.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_header.dart';
import '../widgets/language_switch_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(
          SignUpRequested(
            name: _nameController.text,
            email: _emailController.text,
            password: _passwordController.text,
            languageCode: context.read<LocaleCubit>().state.languageCode,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          // رجّع للصفحة الأولى، والـ AuthGate هيعرض الرئيسية.
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.key.message(l10n))));
        }
      },
      child: Scaffold(
        appBar: AppBar(actions: const [LanguageSwitchButton()]),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AuthHeader(
                        title: l10n.signupTitle,
                        subtitle: l10n.signupSubtitle,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AppTextField(
                                controller: _nameController,
                                label: l10n.fullName,
                                icon: Icons.person_rounded,
                                keyboardType: TextInputType.name,
                                autofillHints: const [AutofillHints.name],
                                validator: Validators.required(l10n),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              AppTextField(
                                controller: _emailController,
                                label: l10n.email,
                                icon: Icons.mail_rounded,
                                keyboardType: TextInputType.emailAddress,
                                autofillHints: const [AutofillHints.email],
                                validator: Validators.email(l10n),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              AppTextField(
                                controller: _passwordController,
                                label: l10n.password,
                                icon: Icons.lock_rounded,
                                isPassword: true,
                                autofillHints: const [AutofillHints.newPassword],
                                validator: Validators.password(l10n),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              AppTextField(
                                controller: _confirmController,
                                label: l10n.confirmPassword,
                                icon: Icons.lock_outline_rounded,
                                isPassword: true,
                                textInputAction: TextInputAction.done,
                                validator: Validators.confirmPassword(
                                  l10n,
                                  () => _passwordController.text,
                                ),
                                onSubmitted: _submit,
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) => PrimaryButton(
                                  label: l10n.signup,
                                  isLoading: state is AuthLoading,
                                  onPressed: _submit,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              l10n.haveAccount,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(l10n.login),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
