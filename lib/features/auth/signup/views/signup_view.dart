import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../res/theme/app_colors.dart';
import '../../../../res/theme/app_text_styles.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Account Type', style: AppTextStyles.label),
              const SizedBox(height: 6),
              Obx(
                () => DropdownButtonFormField<String>(
                  initialValue: controller.accountType.value.isEmpty
                      ? null
                      : controller.accountType.value,
                  hint: const Text('Select One'),
                  items: SignupController.accountTypes
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => controller.accountType.value = v ?? '',
                ),
              ),
              const SizedBox(height: 14),

              _label('Name'),
              TextField(
                onChanged: (v) => controller.name.value = v,
                decoration: const InputDecoration(hintText: 'Enter your Name'),
              ),
              const SizedBox(height: 14),

              _label('Email'),
              TextField(
                onChanged: (v) => controller.email.value = v,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(hintText: 'Enter your email'),
              ),
              Obx(
                () => controller.email.value.isNotEmpty && !controller.emailValid
                    ? _errorText('Please enter a valid email address')
                    : const SizedBox.shrink(),
              ),
              const SizedBox(height: 14),

              _label('Phone'),
              TextField(
                onChanged: (v) => controller.phone.value = v,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(hintText: 'e.g. 01XXXXXXXXX'),
              ),
              Obx(
                () => controller.phone.value.isNotEmpty && !controller.phoneValid
                    ? _errorText('Please enter a valid Bangladeshi phone number (e.g. 01XXXXXXXXX)')
                    : const SizedBox.shrink(),
              ),
              const SizedBox(height: 14),

              _label('Address'),
              TextField(
                onChanged: (v) => controller.address.value = v,
                decoration: const InputDecoration(hintText: 'Enter your full address'),
              ),
              const SizedBox(height: 14),

              _label('Password'),
              Obx(
                () => TextField(
                  onChanged: (v) => controller.password.value = v,
                  obscureText: controller.obscurePassword.value,
                  decoration: InputDecoration(
                    hintText: 'Enter a password',
                    suffixIcon: IconButton(
                      tooltip: controller.obscurePassword.value ? 'Show password' : 'Hide password',
                      onPressed: controller.toggleObscurePassword,
                      icon: Icon(
                        controller.obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textFaint,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              _label('Retype Password'),
              Obx(
                () => TextField(
                  onChanged: (v) => controller.rePassword.value = v,
                  obscureText: controller.obscureRePassword.value,
                  decoration: InputDecoration(
                    hintText: 'Re-enter password',
                    suffixIcon: IconButton(
                      tooltip: controller.obscureRePassword.value ? 'Show password' : 'Hide password',
                      onPressed: controller.toggleObscureRePassword,
                      icon: Icon(
                        controller.obscureRePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textFaint,
                      ),
                    ),
                  ),
                ),
              ),
              Obx(
                () => controller.rePassword.value.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          controller.passwordsMatch ? 'Passwords match' : 'Passwords do not match',
                          style: TextStyle(
                            fontSize: 13,
                            color: controller.passwordsMatch ? AppColors.success : AppColors.error,
                          ),
                        ),
                      ),
              ),

              const SizedBox(height: 24),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.canSubmit && !controller.isLoading.value
                      ? controller.submit
                      : null,
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Sign Up'),
                ),
              ),

              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(child: Divider(color: AppColors.border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('or', style: AppTextStyles.bodyMuted.copyWith(fontSize: 12)),
                  ),
                  const Expanded(child: Divider(color: AppColors.border)),
                ],
              ),
              const SizedBox(height: 16),
              Obx(
                () => SizedBox(
                  height: 50,
                  child: OutlinedButton(
                    onPressed: (controller.isLoading.value || controller.isGoogleLoading.value)
                        ? null
                        : controller.submitGoogle,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.textDark,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: controller.isGoogleLoading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 22,
                                height: 22,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4285F4),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: const Text(
                                  'G',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Sign up with Google',
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                            ],
                          ),
                  ),
                ),
              ),

              Obx(
                () => controller.message.value.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          controller.message.value,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: AppColors.error, fontSize: 13),
                        ),
                      ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text, style: AppTextStyles.label),
      );

  Widget _errorText(String text) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(text, style: const TextStyle(color: AppColors.error, fontSize: 12)),
      );
}
