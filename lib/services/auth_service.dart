import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_guide/exceptions/auth_exception.dart';
import 'package:farm_guide/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  // FireBase instances
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Create User with Email & Password and save additional details
  Future<void> signupNewUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // 1. Create user in Firebase Auth
      final UserCredential userCredential =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Get the newly created user's ID
      final String userId = userCredential.user!.uid;

      // 3. Create user model
      final user = UserModel(
        userId: userId,
        name: name,
        email: email,
      );

      // 4. Save user details to Firestore
      await _firebaseFirestore
          .collection('users')
          .doc(userId)
          .set(user.toJson());
    } on FirebaseAuthException catch (error) {
      throw Exception(mapFirebaseAuthExceptionCode(error.code));
    } catch (error) {
      print("Error creating user: $error");
    }
  }

  /// Sign in User Email and Password
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (error) {
      throw Exception(mapFirebaseAuthExceptionCode(error.code));
    } catch (error) {
      print("Error sign out user: $error");
    }
  }

  /// Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Trigger the Google Sign In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create a new credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(credential);

      // Check if user is new or existing
      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        // Save user data to Firestore if new user
        final user = UserModel(
          userId: userCredential.user!.uid,
          name: userCredential.user!.displayName ??
              googleUser.displayName ??
              'No Name',
          email: userCredential.user!.email ?? googleUser.email,
        );

        await _firebaseFirestore
            .collection('users')
            .doc(userCredential.user!.uid)
            .set(user.toJson());
      }

      return userCredential;
    } on FirebaseAuthException catch (error) {
      print("Google sign in error: ${error.message}");
      throw Exception(mapFirebaseAuthExceptionCode(error.code));
    } catch (error) {
      print("Error signing in with Google: $error");
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut(); // Sign out from Google first
      await _firebaseAuth.signOut();
      print('User signed out successfully');
    } on FirebaseAuthException catch (error) {
      print('Sign out error: ${error.message}');
      throw Exception(mapFirebaseAuthExceptionCode(error.code));
    } catch (error) {
      print('Unexpected sign out error: $error');
    }
  }

  // Forgot Password
  Future<void> forgotPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      print('Sign out error: ${error.message}');
      throw Exception(mapFirebaseAuthExceptionCode(error.code));
    } catch (error) {
      print("Forgot password error: $error");
    }
  }

  // Get current user details
  Future<UserModel?> getCurrentUser() async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;

      if (firebaseUser != null) {
        // Fetch additional user data from Firestore
        final DocumentSnapshot userDoc = await _firebaseFirestore
            .collection('users')
            .doc(firebaseUser.uid)
            .get();

        if (userDoc.exists) {
          return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
        } else {
          // If user document doesn't exist, create a basic user model from Firebase Auth data
          return UserModel(
            userId: firebaseUser.uid,
            name: firebaseUser.displayName ?? 'No Name',
            email: firebaseUser.email ?? 'No Email',
          );
        }
      }
      return null;
    } catch (error) {
      print("Error getting current user: $error");
      return null;
    }
  }
}
