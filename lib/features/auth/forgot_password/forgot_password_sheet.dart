import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../res/theme/app_colors.dart';
import '../../../res/theme/app_text_styles.dart';
import '../../../shared/widgets/snack_message.dart';

void showForgotPasswordSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _ForgotPasswordSheet(),
  );
}

class _ForgotPasswordSheet extends StatefulWidget {
  const _ForgotPasswordSheet();

  @override
  State<_ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<_ForgotPasswordSheet> {
  final _dio = Get.find<DioClient>();
  final _identifierCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  int _step = 0; // 0: request code, 1: verify code, 2: set new password
  String _resetToken = '';
  bool _loading = false;
  bool _obscure = true;
  String _error = '';

  @override
  void dispose() {
    _identifierCtrl.dispose();
    _codeCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String _extractError(Object e, String fallback) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is Map && data['message'] != null) return data['message'].toString();
    }
    return fallback;
  }

  Future<void> _sendCode() async {
    final id = _identifierCtrl.text.trim();
    if (id.isEmpty) {
      setState(() => _error = 'Please enter your email or phone number.');
      return;
    }
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      await _dio.post(ApiEndpoints.forgotPassword, data: {'emailOrPhone': id});
      if (!mounted) return;
      setState(() => _step = 1);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _extractError(e, 'Could not send reset code.'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _verifyCode() async {
    final code = _codeCtrl.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Please enter the verification code.');
      return;
    }
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final res = await _dio.post(ApiEndpoints.verifyResetCode, data: {
        'emailOrPhone': _identifierCtrl.text.trim(),
        'code': code,
      });
      final data = res.data;
      final token = data is Map ? (data['resetToken'] ?? data['token'] ?? '').toString() : '';
      if (token.isEmpty) {
        setState(() => _error = 'Invalid verification response.');
        return;
      }
      if (!mounted) return;
      setState(() {
        _resetToken = token;
        _step = 2;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _extractError(e, 'Invalid or expired verification code.'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resetPassword() async {
    final pass = _passwordCtrl.text;
    final confirm = _confirmCtrl.text;
    if (pass.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters.');
      return;
    }
    if (pass != confirm) {
      setState(() => _error = 'Passwords do not match.');
      return;
    }
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      await _dio.post(ApiEndpoints.resetPassword, data: {
        'resetToken': _resetToken,
        'newPassword': pass,
      });
      if (!mounted) return;
      Navigator.of(context).pop();
      SnackMessage.showSuccess('Password reset successful. Please log in.');
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _extractError(e, 'Failed to reset password.'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, bottomInset + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _step == 0
                    ? 'Forgot Password'
                    : _step == 1
                        ? 'Enter Verification Code'
                        : 'Set New Password',
                style: AppTextStyles.subheading,
              ),
              IconButton(
                tooltip: 'Close',
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_step == 0) ...[
            const Text(
              'Enter your registered email or phone number to receive a verification code.',
              style: AppTextStyles.bodyMuted,
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _identifierCtrl,
              decoration: const InputDecoration(hintText: 'Email or phone number'),
            ),
          ] else if (_step == 1) ...[
            Text(
              'Enter the code sent for ${_identifierCtrl.text.trim()}.',
              style: AppTextStyles.bodyMuted,
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _codeCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: '6-digit code'),
            ),
          ] else ...[
            TextField(
              controller: _passwordCtrl,
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'New password (min 6 chars)',
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _confirmCtrl,
              obscureText: _obscure,
              decoration: const InputDecoration(hintText: 'Confirm new password'),
            ),
          ],
          if (_error.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(_error, style: const TextStyle(color: AppColors.error, fontSize: 13)),
          ],
          const SizedBox(height: 18),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _loading
                  ? null
                  : _step == 0
                      ? _sendCode
                      : _step == 1
                          ? _verifyCode
                          : _resetPassword,
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : Text(_step == 0 ? 'Send Code' : _step == 1 ? 'Verify Code' : 'Reset Password'),
            ),
          ),
        ],
      ),
    );
  }
}
