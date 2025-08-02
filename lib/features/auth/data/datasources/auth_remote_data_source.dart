import 'package:boarding/core/error/exceptions.dart';
import 'package:boarding/core/secrets/google_sign_keys.dart';
import 'package:boarding/features/auth/data/model/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Session? get currentUserSession;
  Future<void> signupWithEmailPassword({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
  Future<UserModel> signinWithEmailPassword({
    required String email,
    required String password,
  });
  Future<void> verifyOTP({required String email, required String token});
  Future<void> resendOTP({required String email});
  Future<UserModel> signinWithGoogle();
  Future<UserModel?> getCurrentUserData();
  Future<void> logout();
  Future<void> forgotPassword({required String email});
  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Session? get currentUserSession => supabaseClient.auth.currentSession; //this doesn't give the user details, only the session and few data

  @override
  Future<UserModel> signinWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user == null) {
        throw ServerException('User is null');
      }
      final userData = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id);

      if (userData.isEmpty) {
        throw ServerException('User profile not found');
      }
      return UserModel.fromJson(
        userData.first,
      ).copyWith(email: response.user!.email);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> signupWithEmailPassword({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {'first_name': firstName, 'last_name': lastName},
      );
      if (response.user == null) {
        throw ServerException('User signup failed');
      }
      if (response.user!.identities!.isEmpty) {
        throw ServerException('Email is already registered');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> verifyOTP({required String email, required String token}) async {
    try {
      final response = await supabaseClient.auth.verifyOTP(
        type: OtpType.signup,
        token: token,
        email: email,
      );
      if (response.user == null) {
        throw ServerException('OTP verification failed');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> resendOTP({required String email}) async {
    try {
      await supabaseClient.auth.resend(type: OtpType.signup, email: email);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signinWithGoogle() async {
    try {
      const webClientId = GoogleSignKeys.webClientId;
      const iosClientId = GoogleSignKeys.iosClientId;

      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize(
        clientId: iosClientId,
        serverClientId: webClientId,
      );
      final googleAccount = await googleSignIn.authenticate();
      final idToken = googleAccount.authentication.idToken;
      if (idToken == null) {
        throw 'No ID Token found.';
      }
      final response = await supabaseClient.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
      );
      if (response.user == null) {
        throw ServerException('Google sign-in failed');
      }
      final userData = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id);
      if (userData.isEmpty) {
        throw ServerException('User profile not found');
      }
      return UserModel.fromJson(
        userData.first,
      ).copyWith(email: response.user!.email);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if (currentUserSession != null) {
        final userData = await supabaseClient //this only return 1
            .from('profiles')
            .select()
            .eq('id', currentUserSession!.user.id);
        return UserModel.fromJson(
          userData.first,
        ).copyWith(email: currentUserSession!.user.email);
      }
      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    try {
      await supabaseClient.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    try {
      final response = await supabaseClient.auth.verifyOTP(
        type: OtpType.recovery,
        token: token,
        email: email,
      );

      if (response.user == null) {
        throw ServerException('Invalid recovery token');
      }

      await supabaseClient.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
