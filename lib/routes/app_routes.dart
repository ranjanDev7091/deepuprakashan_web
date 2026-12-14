abstract class AppRoutes {
  static const String home = '/';
  static const String about = '/about';
  static const String contact = '/contact';
  static const String blogs = '/blogs';
  static const String catalogues = '/catalogues';
  static const String gallery = '/gallery';
  static const String login = '/login';
  static const String support = '/support';
  static const String cart = '/cart';
  static const String privacy = '/privacy-policy';
  static const String terms = '/terms-and-conditions';
  static const String career = '/career';
  static const String team = '/team';

  // Dynamic Routes (Future API ke liye)
  static const String bookDetail = '/book/:id';
  static const String blogDetail = '/blog/:id';
  static const String wildcard = '/:wildcard(.*)';
  static const String qrRedirect = '/qr/:code(.*)';

  static String bookDetailPath(String id) => '/book/$id';
  static String blogDetailPath(String id) => '/blog/$id';
}