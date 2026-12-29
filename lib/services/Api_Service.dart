import 'dart:convert';
import 'package:http/http.dart' as http;

import '../constants/rs_u.dart';
import '../models/book_model.dart';
import '../models/career_model.dart';
import '../models/category_model.dart';
import '../models/class_model.dart';

class ApiService {
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// 1. Class List API (Body mein kuch nahi jayega)
  static Future<List<ClassModel>> fetchClasses() async {
    try {
      final response = await http.post(
        ApiConstants.getUrl(ApiConstants.classList),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['STATUS'] == 'SUCCESS' && decoded['DATA'] is List) {
          return (decoded['DATA'] as List)
              .map((e) => ClassModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
    } catch (e) {
      print('fetchClasses error: $e');
    }
    return [];
  }

  /// 2. Books By Class API (category_id: 1 = CBSE, 2 = ICSE)
  static Future<List<BookModel>> fetchBooksByClass({
    required int classId,
    required int categoryId,
  }) async
  {
    try {
      final response = await http.post(
        ApiConstants.getUrl(ApiConstants.getBooksByClass),
        headers: _headers,
        body: jsonEncode({
          'class_id': classId,
          'category_id': categoryId,
        }),
      );


      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['STATUS'] == 'SUCCESS' && decoded['DATA'] is List) {
          return (decoded['DATA'] as List)
              .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
    } catch (e) {
      print('fetchBooksByClass error: $e');
    }
    return [];
  }

  /// 3. Career API (Body mein kuch nahi jayega)
  static Future<List<CareerModel>> fetchCareer() async {
    try {
      final response = await http.post(
        ApiConstants.getUrl(ApiConstants.career),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['STATUS'] == 'SUCCESS' &&
            decoded['DATA'] is Map<String, dynamic>) {
          final list = decoded['DATA']['career'];
          if (list is List) {
            return list
                .map((e) => CareerModel.fromJson(e as Map<String, dynamic>))
                .toList();
          }
        }
      }
    } catch (e) {
      print('fetchCareer error: $e');
    }
    return [];
  }

  /// 4. Category List API (Body mein kuch nahi jayega)
  static Future<List<CategoryModel>> fetchCategories() async {
    try {
      final response = await http.post(
        ApiConstants.getUrl(ApiConstants.categoryList),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['STATUS'] == 'SUCCESS' && decoded['DATA'] is List) {
          return (decoded['DATA'] as List)
              .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }
    } catch (e) {
      print('fetchCategories error: $e');
    }
    return [];
  }

  /// 5. Save Contact Enquiry API
  static Future<String?> saveContact({
    required String name,
    required String phone,
    required String email,
    required String message,
  }) async {
    try {
      final response = await http.post(
        ApiConstants.getUrl(ApiConstants.saveContact),
        headers: _headers,
        body: jsonEncode({
          'name': name,
          'phone': phone,
          'email': email,
          'message': message,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['STATUS'] == 'SUCCESS') {
          return (decoded['MESSAGE'] ?? 'Submitted successfully!').toString();
        }
      }
    } catch (e) {
      print('saveContact error: $e');
    }
    return null;
  }

}