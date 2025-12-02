import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie.dart';

class FirebaseHelper {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// تسجيل دخول
  static Future<User?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return credential.user;
    } catch (e) {
      rethrow;
    }
  }

  /// تسجيل مستخدم جديد
  static Future<User?> signUp(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return credential.user;
    } catch (e) {
      rethrow;
    }
  }

  /// تسجيل الخروج
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  /// جلب المستخدم الحالي
  static User? currentUser() {
    return _auth.currentUser;
  }

  /// إضافة فيلم للمفضلة
  static Future<void> addFavorite(Movie movie) async {
    final user = _auth.currentUser;
    if (user != null) {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .doc(movie.id)
          .set({
        'title': movie.title,
        'posterUrl': movie.posterUrl,
        'genre': movie.genre,
        'year': movie.year,
        'rating': movie.rating,
        'description': movie.description,
        'type': movie.type,
        'promoVideoUrl': movie.promoVideoUrl, // هنا أضفناه
      });
    }
  }

  /// إزالة فيلم من المفضلة
  static Future<void> removeFavorite(String movieId) async {
    final user = _auth.currentUser;
    if (user != null) {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .doc(movieId)
          .delete();
    }
  }

  /// جلب قائمة المفضلات
  static Stream<List<Movie>> getFavorites() {
    final user = _auth.currentUser;
    if (user != null) {
      return _firestore
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) {
        final data = doc.data();
        return Movie(
          id: doc.id,
          title: data['title'] ?? '',
          description: data['description'] ?? '',
          genre: data['genre'] ?? '',
          year: data['year'] ?? 0,
          rating: (data['rating'] ?? 0).toDouble(),
          posterUrl: data['posterUrl'] ?? '',
          type: data['type'] ?? 'movie',
          promoVideoUrl: data['promoVideoUrl'] ?? '', // أضفناه هنا
        );
      }).toList());
    } else {
      return const Stream.empty();
    }
  }
}
