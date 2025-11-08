import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _usersCollection = 'users';

  // Login: Fetch users collection and match email & password manually
  Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final querySnapshot = await _firestore.collection(_usersCollection).get();
      for (var doc in querySnapshot.docs) {
        final data = doc.data();
        if (data['email'] == email && data['password'] == password) {
          return data; // Return user data including name
        }
      }
      return null; // No match
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  // Logout: Handled in UI
  Future<void> logout() async {
    // No-op
  }

  // Check if user is logged in: Assume false on app start
  Future<bool> isLoggedIn() async {
    return false;
  }
}
