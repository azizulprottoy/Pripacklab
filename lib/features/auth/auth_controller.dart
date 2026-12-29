import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../app/routes/routes_path.dart';
import '../../core/storage/session_storage.dart';
import 'auth_repository.dart';
import 'login/models/app_user.dart';

/// App-wide session state — mirrors reacttemplate's AuthProvider context.
/// Registered permanent in main() so any screen can react to login state.
class AuthController extends GetxController {
  // Web OAuth client ID from pripacklab-ecosystem (client_type: 3) so
  // google_sign_in 7.x returns an ID token for Firebase Auth on Android.
  static const String _googleServerClientId =
      '900604999849-jglfdqluf2ggmdp524mct7im4ofd3ghr.apps.googleusercontent.com';

  final SessionStorage _session = Get.find<SessionStorage>();
  final AuthRepository _authRepository = Get.find<AuthRepository>();

  final Rxn<AppUser> user = Rxn<AppUser>();
  final RxBool isLoading = false.obs;
  bool _googleInitialized = false;

  bool get isLoggedIn => user.value != null;

  @override
  void onInit() {
    super.onInit();
    restoreSession();
  }

  void restoreSession() {
    final cached = _session.user;
    if (cached != null) {
      user.value = AppUser.fromJson(cached);
    }
  }

  Future<void> _ensureGoogleInitialized() async {
    if (_googleInitialized || kIsWeb) return;
    await GoogleSignIn.instance.initialize(serverClientId: _googleServerClientId);
    _googleInitialized = true;
  }

  /// Returns null on success, or an error message to display on failure.
  Future<String?> login({
    required String emailOrPhone,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      final data = await _authRepository.login(
        emailOrPhone: emailOrPhone,
        password: password,
      );

      if (data['success'] == true && data['token'] != null && data['user'] != null) {
        final userJson = data['user'] as Map<String, dynamic>;
        await _session.saveSession(token: data['token'], user: userJson);
        user.value = AppUser.fromJson(userJson);
        return null;
      }
      return data['message']?.toString() ?? 'Invalid credentials';
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is Map<String, dynamic>) {
        return body['message']?.toString() ?? 'Login failed';
      }
      return 'Network error. Check your connection.';
    } catch (e) {
      return 'Something went wrong. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign in or sign up with Google via Firebase Auth and exchange the
  /// Firebase ID token for a PriPackLab session JWT.
  /// Returns `null` on success, `'__cancelled__'` if the user closed the sheet,
  /// or a human-readable error message.
  Future<String?> loginWithGoogle({String? accountType}) async {
    isLoading.value = true;
    try {
      final UserCredential userCred;
      if (kIsWeb) {
        userCred = await FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider());
      } else {
        await _ensureGoogleInitialized();
        final GoogleSignInAccount googleUser = await GoogleSignIn.instance.authenticate();
        final GoogleSignInAuthentication googleAuth = googleUser.authentication;
        final idToken = googleAuth.idToken;
        if (idToken == null || idToken.isEmpty) {
          return 'Could not retrieve Google identity token. Please try again.';
        }
        final credential = GoogleAuthProvider.credential(idToken: idToken);
        userCred = await FirebaseAuth.instance.signInWithCredential(credential);
      }

      final firebaseIdToken = await userCred.user?.getIdToken();
      if (firebaseIdToken == null || firebaseIdToken.isEmpty) {
        return 'Failed to verify Google sign-in with Firebase.';
      }

      final data = await _authRepository.loginWithGoogle(
        idToken: firebaseIdToken,
        accountType: accountType,
      );

      if (data['success'] == true && data['token'] != null && data['user'] != null) {
        final userJson = data['user'] as Map<String, dynamic>;
        await _session.saveSession(token: data['token'], user: userJson);
        user.value = AppUser.fromJson(userJson);
        return null;
      }
      return data['message']?.toString() ?? 'Google sign-in failed';
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return '__cancelled__';
      return 'Google sign-in failed (${e.code.name}).';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Firebase Google sign-in failed.';
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is Map<String, dynamic>) {
        return body['message']?.toString() ?? 'Google sign-in failed';
      }
      return 'Network error. Check your connection.';
    } catch (_) {
      return 'Google sign-in failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      if (!kIsWeb && _googleInitialized) {
        await GoogleSignIn.instance.signOut();
      }
      await FirebaseAuth.instance.signOut();
    } catch (_) {}
    await _session.clear();
    user.value = null;
    Get.offAllNamed(RoutesPath.login);
  }
}
