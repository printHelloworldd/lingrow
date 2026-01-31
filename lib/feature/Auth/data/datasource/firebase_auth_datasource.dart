import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// A data source class that provides Firebase Authentication functionality.
///
/// This class serves as a wrapper around Firebase Auth to provide
/// common authentication operations including user sign-up, sign-in,
/// password reset, email verification, and Google OAuth integration.
///
/// Example usage:
/// ```dart
/// final authDataSource = FirebaseAuthDatasource();
///
/// // Sign up a new user
/// final credential = await authDataSource.signUp(
///   email: 'user@example.com',
///   password: 'securePassword123'
/// );
///
/// // Check if user is authenticated
/// final userId = authDataSource.getCurrentUserID();
/// if (userId != null) {
///   print('User is authenticated: $userId');
/// }
/// ```
class FirebaseAuthDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // FirebaseAuthDatasource() {
  //   _auth.useAuthEmulator("127.0.0.1", 7077);
  // }

  String? getCurrentUserID() {
    return _auth.currentUser?.uid;
  }

  String? getCurrentUserEmail() {
    return _auth.currentUser?.email;
  }

  Future<String?> getUserIdToken() async {
    final String? token = await _auth.currentUser?.getIdToken(true);
    return token;
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> sendVerificationEmail() async {
    await _auth.currentUser!.sendEmailVerification();
  }

  bool checkEmailVerification() {
    return _auth.currentUser!.emailVerified;
  }

  Future<void> reloadCurrentUser() async {
    await _auth.currentUser!.reload();
  }

  /// Creates a new user account with email and password.
  ///
  /// [email] The user's email address (will be trimmed of whitespace).
  /// [password] The user's password.
  ///
  /// Returns a [UserCredential] containing information about the newly
  /// created user account.
  ///
  /// Throws a [FirebaseAuthException] if the account creation fails
  /// (e.g., email already in use, weak password).
  ///
  /// Example:
  /// ```dart
  /// try {
  ///   final credential = await authDataSource.signUp(
  ///     email: 'newuser@example.com',
  ///     password: 'securePassword123'
  ///   );
  ///   print('User created: ${credential.user?.uid}');
  /// } catch (e) {
  ///   print('Sign up failed: $e');
  /// }
  /// ```
  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(code: e.code, message: e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  /// Signs in a user with email and password.
  ///
  /// [email] The user's email address (will be trimmed of whitespace).
  /// [password] The user's password.
  ///
  /// Returns a [UserCredential] containing information about the
  /// authenticated user.
  ///
  /// Throws a [FirebaseAuthException] if the sign-in fails
  /// (e.g., invalid email, wrong password, user not found).
  ///
  /// Example:
  /// ```dart
  /// try {
  ///   final credential = await authDataSource.signIn(
  ///     email: 'user@example.com',
  ///     password: 'userPassword123'
  ///   );
  ///   print('User signed in: ${credential.user?.uid}');
  /// } catch (e) {
  ///   print('Sign in failed: $e');
  /// }
  /// ```
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(code: e.code, message: e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<UserCredential> signInViaGoogle() async {
    try {
      await GoogleSignIn.instance.initialize();

      final GoogleSignInAccount gUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication gAuth = gUser.authentication;

      // const List<String> scopes = <String>[
      //   'https://www.googleapis.com/auth/contacts.readonly',
      // ];

      // final GoogleSignInClientAuthorization authorization = await gUser
      //     .authorizationClient
      //     .authorizeScopes(scopes);

      final OAuthCredential credential = GoogleAuthProvider.credential(
        // accessToken: authorization.accessToken,
        idToken: gAuth.idToken,
      );

      return _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw FirebaseAuthException(code: e.code, message: e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  /// Signs out the current user.
  ///
  /// After calling this method, the user will need to sign in again
  /// to access protected resources.
  ///
  /// Example:
  /// ```dart
  /// await authDataSource.signOut();
  /// print('User signed out successfully');
  /// ```
  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn.instance.disconnect(); // полностью удаляет доступ
      await GoogleSignIn.instance.signOut(); // завершает сессию
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
