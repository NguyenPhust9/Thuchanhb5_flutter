import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/post_model.dart';
import 'package:uuid/uuid.dart';

class PostService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  /// 🟢 Hàm thêm bài đăng mới sau khi đã upload ảnh lên Cloudinary
  Future<void> addPost(String imageUrl, String description) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('Người dùng chưa đăng nhập');

    final postId = const Uuid().v4();

    final post = Post(
      id: postId,
      imageUrl: imageUrl,
      description: description,
      userId: user.uid,
      createdAt: DateTime.now(),
    );

    await _firestore.collection('posts').doc(postId).set(post.toJson());
  }

  /// 🔵 Stream lấy danh sách bài đăng realtime
  Stream<List<Post>> getPosts() {
    return _firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Post.fromJson(doc.data()))
            .toList());
  }
}
