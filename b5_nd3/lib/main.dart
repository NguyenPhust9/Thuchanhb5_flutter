import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'firebase_options.dart'; // tự động sinh ra khi chạy `flutterfire configure`

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Khởi tạo Firebase với cấu hình hiện tại
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('❌ Lỗi khởi tạo Firebase: $e');
  }

  runApp(const PhotoShareApp());
}

class PhotoShareApp extends StatelessWidget {
  const PhotoShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Photo Share',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AuthGate(),
    );
  }
}

/// Widget trung gian để xác định màn hình hiển thị (Home hoặc Login)
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 1️⃣ Đang chờ Firebase xác thực
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // 2️⃣ Nếu có lỗi
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text(
                'Lỗi kết nối Firebase: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }

        // 3️⃣ Nếu đã đăng nhập
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // 4️⃣ Nếu chưa đăng nhập
        return const LoginScreen();
      },
    );
  }
}
