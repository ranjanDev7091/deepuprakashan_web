

// class ApiConstants {
//   // static const String stagingBaseUrl = 'https://staging.deepuprakashan.com/website-app-api';
//   // static const String prodBaseUrl = 'https://deepuprakashan.com/website-app-api';
//   static const String prodBaseUrl = 'https://apis.deepuprakashan.com/website-app-api';
//
//   // static const String baseUrl = stagingBaseUrl;
//   static const String baseUrl = prodBaseUrl;
//
//   // ==========================================
//   // API ENDPOINTS
//   // ==========================================
//   static const String home = '/';
//   static const String classList = '/class-list';
//   static const String getBooksByClass = '/get-books-by-class';
//   static const String about = '/about';
//   static const String books = '/books';
//   static const String video = '/video';
//   static const String contact = '/contact';
//   static const String gallery = '/gallery';
//   static const String career = '/career';
//   static const String card = '/card';
//   static const String catalog = '/catalog';
//   static const String teams = '/teams';
//   static const String terms = '/terms';
//   static const String privacyPolicy = '/privacy-policy';
//   static const String blog = '/blog';
//   static const String blogPage = '/blog-page';
//   static const String categoryList = '/category-list';
//   static const String saveContact = '/save-contact';
//
//
//
//   static Uri getUrl(String endpoint, {Map<String, String>? queryParams}) {
//     final uri = Uri.parse('$baseUrl$endpoint');
//     if (queryParams != null && queryParams.isNotEmpty) {
//       return uri.replace(queryParameters: queryParams);
//     }
//     return uri;
//   }
// }

class ApiConstants {
  // static const String stagingBaseUrl = 'https://staging.deepuprakashan.com/website-app-api';
  // static const String prodBaseUrl = 'https://deepuprakashan.com/website-app-api';
  static const String prodBaseUrl = 'https://apis.deepuprakashan.com/website-app-api';

  // static const String baseUrl = stagingBaseUrl;
  static const String baseUrl = prodBaseUrl;

  /// Automatically extracts scheme + host (e.g. 'https://apis.deepuprakashan.com')
  static String get mediaBaseUrl => Uri.parse(baseUrl).origin;

  // ==========================================
  // API ENDPOINTS
  // ==========================================
  static const String home = '/';
  static const String classList = '/class-list';
  static const String getBooksByClass = '/get-books-by-class';
  static const String about = '/about';
  static const String books = '/books';
  static const String video = '/video';
  static const String contact = '/contact';
  static const String gallery = '/gallery';
  static const String career = '/career';
  static const String card = '/card';
  static const String catalog = '/catalog';
  static const String teams = '/teams';
  static const String terms = '/terms';
  static const String privacyPolicy = '/privacy-policy';
  static const String blog = '/blog';
  static const String blogPage = '/blog-page';
  static const String categoryList = '/category-list';
  static const String saveContact = '/save-contact';

  static Uri getUrl(String endpoint, {Map<String, String>? queryParams}) {
    final uri = Uri.parse('$baseUrl$endpoint');
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }
}