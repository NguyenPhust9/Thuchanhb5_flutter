// ignore_for_file: avoid_print

import 'dart:io';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';
// ignore: depend_on_referenced_packages
import 'package:mime/mime.dart';

class CloudinaryService {
  final String cloudName = 'dvfjuqoe8'; // ví dụ: mycloud123
  final String uploadPreset = 'ml_default'; // tạo trong Cloudinary dashboard

  Future<String?> uploadImage(File imageFile) async {
    final url = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');

    final mimeTypeData = lookupMimeType(imageFile.path)?.split('/');
    if (mimeTypeData == null) return null;

    final request = http.MultipartRequest('POST', url)
      ..fields['upload_preset'] = uploadPreset
      ..files.add(await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
        contentType: MediaType(mimeTypeData[0], mimeTypeData[1]),
      ));

    final response = await request.send();

    if (response.statusCode == 200) {
      final responseData = await http.Response.fromStream(response);
      final imageUrl = RegExp(r'"secure_url":"(.*?)"')
          .firstMatch(responseData.body)
          ?.group(1)
          ?.replaceAll(r'\"', '"');
      return imageUrl;
    } else {
      print('❌ Upload thất bại: ${response.statusCode}');
      return null;
    }
  }
}
