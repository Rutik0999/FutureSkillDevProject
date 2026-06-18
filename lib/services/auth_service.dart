import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // ================= REGISTER USER =================

  Future<UserCredential> registerUser({
    required String name,
    required String email,
    required String mobile,
    required String password,

    required String college,
    required String branch,
    required String year,
    required String internshipDomain,

    required List<String> skills,
  }) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    User user = userCredential.user!;

    await _firestore.collection("users").doc(user.uid).set({
      "uid": user.uid,

      "name": name,

      "email": email,

      "mobile": mobile,

      "college": college,

      "branch": branch,

      "year": year,

      "internshipDomain": internshipDomain,

      "skills": skills,

      "createdAt": Timestamp.now(),
    });

    await user.updateDisplayName(name);

    return userCredential;
  }

  // ================= LOGIN USER =================

  Future<UserCredential> loginUser({
    required String email,

    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,

      password: password,
    );
  }

  // ================= GOOGLE LOGIN =================

  Future<UserCredential?> signInWithGoogle() async {
    try {
      GoogleAuthProvider googleProvider = GoogleAuthProvider();

      UserCredential userCredential = await _auth.signInWithPopup(
        googleProvider,
      );

      User user = userCredential.user!;

      DocumentSnapshot doc =
          await _firestore.collection("users").doc(user.uid).get();

      // First time Google Login

      if (!doc.exists) {
        await _firestore.collection("users").doc(user.uid).set({
          "uid": user.uid,

          "name": user.displayName ?? "",

          "email": user.email ?? "",

          "mobile": "",

          "college": "",

          "branch": "",

          "year": "",

          "internshipDomain": "",

          "skills": [],

          "createdAt": Timestamp.now(),
        });
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      print("Firebase Google Login Error : ${e.message}");

      return null;
    } catch (e) {
      print("Google Login Error : $e");

      return null;
    }
  }
  // ================= FORGOT PASSWORD =================

  Future<void> forgotPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Failed to send reset email");
    }
  }

  // ================= UPDATE PROFILE =================

  Future<void> updateUserProfile({
    required String name,

    required String mobile,

    required String college,

    required String branch,

    required String year,

    required String internshipDomain,

    required List<String> skills,
  }) async {
    User? user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    await _firestore.collection("users").doc(user.uid).update({
      "name": name,

      "mobile": mobile,

      "college": college,

      "branch": branch,

      "year": year,

      "internshipDomain": internshipDomain,

      "skills": skills,
    });

    await user.updateDisplayName(name);
  }

  // ================= GET USER DATA =================

  Future<DocumentSnapshot> getUserData() async {
    User? user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    return await _firestore.collection("users").doc(user.uid).get();
  }

  // ================= LOGOUT =================

  Future<void> logout() async {
    await _auth.signOut();
  }

  // ================= CURRENT USER =================

  User? get currentUser => _auth.currentUser;
}
