import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/services/local_storage_service.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';

/// Login/Register screen based on Stitch design.
///
/// Large white card with rounded top, tab bar (Masuk/Daftar),
/// email/password fields, Google login button.
class LoginRegisterScreen extends StatefulWidget {
  const LoginRegisterScreen({super.key});

  @override
  State<LoginRegisterScreen> createState() => _LoginRegisterScreenState();
}

class _LoginRegisterScreenState extends State<LoginRegisterScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Login controllers
  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  bool _loginPasswordVisible = false;

  // Register controllers
  final _registerNameController = TextEditingController();
  final _registerEmailController = TextEditingController();
  final _registerPasswordController = TextEditingController();
  final _registerConfirmController = TextEditingController();
  bool _registerPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _registerNameController.dispose();
    _registerEmailController.dispose();
    _registerPasswordController.dispose();
    _registerConfirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.limeLight,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top spacer ──
            const SizedBox(height: 32),

            // ── White card area ──
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 32),

                      // ── Logo ──
                      Text('GiziGo', style: AppTextStyles.displayLarge),
                      const SizedBox(height: 8),
                      Text(
                        'Selamat datang kembali! Mari lanjutkan\nperjalanan sehatmu.',
                        style: AppTextStyles.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),

                      // ── Tab bar ──
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.border,
                              width: 1,
                            ),
                          ),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          onTap: (_) => setState(() {}),
                          labelColor: AppColors.primary,
                          unselectedLabelColor: AppColors.textTertiary,
                          labelStyle: AppTextStyles.bodyMedium,
                          unselectedLabelStyle: AppTextStyles.body,
                          indicatorColor: AppColors.primary,
                          indicatorWeight: 2.5,
                          tabs: const [
                            Tab(text: 'Masuk'),
                            Tab(text: 'Daftar'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ── Tab content ──
                      AnimatedCrossFade(
                        duration: const Duration(milliseconds: 300),
                        crossFadeState: _tabController.index == 0
                            ? CrossFadeState.showFirst
                            : CrossFadeState.showSecond,
                        firstChild: _buildLoginForm(),
                        secondChild: _buildRegisterForm(),
                      ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email
        AppTextField(
          label: 'Email',
          hint: 'nama@email.com',
          prefixIcon: Icons.mail_outline_rounded,
          controller: _loginEmailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: AppSpacing.md),

        // Password
        AppTextField(
          label: 'Kata Sandi',
          hint: '••••••••',
          prefixIcon: Icons.lock_outline_rounded,
          controller: _loginPasswordController,
          obscureText: !_loginPasswordVisible,
          suffix: IconButton(
            icon: Icon(
              _loginPasswordVisible
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 20,
              color: AppColors.textTertiary,
            ),
            onPressed: () {
              setState(() => _loginPasswordVisible = !_loginPasswordVisible);
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xs),

        // Forgot password
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: Text(
              'Lupa kata sandi?',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Login button
        AppButton.primary(
          text: 'Masuk Sekarang',
          onPressed: () async {
            await LocalStorageService.saveLoginStatus(true);
            if (mounted) {
              context.go('/home');
            }
          },
        ),
        const SizedBox(height: AppSpacing.lg),

        // Divider "atau"
        _buildOrDivider(),
        const SizedBox(height: AppSpacing.lg),

        // Google login button
        _buildGoogleButton(),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Name
        AppTextField(
          label: 'Nama Lengkap',
          hint: 'Masukkan nama lengkap',
          prefixIcon: Icons.person_outline_rounded,
          controller: _registerNameController,
        ),
        const SizedBox(height: AppSpacing.md),

        // Email
        AppTextField(
          label: 'Email',
          hint: 'nama@email.com',
          prefixIcon: Icons.mail_outline_rounded,
          controller: _registerEmailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: AppSpacing.md),

        // Password
        AppTextField(
          label: 'Kata Sandi',
          hint: 'Minimal 6 karakter',
          prefixIcon: Icons.lock_outline_rounded,
          controller: _registerPasswordController,
          obscureText: !_registerPasswordVisible,
          suffix: IconButton(
            icon: Icon(
              _registerPasswordVisible
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 20,
              color: AppColors.textTertiary,
            ),
            onPressed: () {
              setState(
                  () => _registerPasswordVisible = !_registerPasswordVisible);
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // Confirm password
        AppTextField(
          label: 'Konfirmasi Kata Sandi',
          hint: 'Ulangi kata sandi',
          prefixIcon: Icons.lock_outline_rounded,
          controller: _registerConfirmController,
          obscureText: true,
        ),
        const SizedBox(height: AppSpacing.xl),

        // Register button
        AppButton.primary(
          text: 'Daftar Sekarang',
          onPressed: () async {
            await LocalStorageService.saveLoginStatus(true);
            if (mounted) {
              context.go('/home');
            }
          },
        ),
        const SizedBox(height: AppSpacing.lg),

        // Divider
        _buildOrDivider(),
        const SizedBox(height: AppSpacing.lg),

        // Google login
        _buildGoogleButton(),
      ],
    );
  }

  Widget _buildOrDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('atau', style: AppTextStyles.caption),
        ),
        const Expanded(child: Divider(color: AppColors.border)),
      ],
    );
  }

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () async {
          await LocalStorageService.saveLoginStatus(true);
          if (mounted) {
            context.go('/home');
          }
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
        icon: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Center(
            child: Text(
              'G',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4285F4),
              ),
            ),
          ),
        ),
        label: Text(
          'Masuk dengan Google',
          style: AppTextStyles.bodyMedium,
        ),
      ),
    );
  }
}
