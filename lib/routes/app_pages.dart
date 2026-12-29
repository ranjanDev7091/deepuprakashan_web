

import 'package:jaspr_router/jaspr_router.dart';

import '../screen/about_us/about_page.dart';
import '../screen/blogs/blog_detail_page.dart';
import '../screen/blogs/blogs_page.dart';
import '../screen/cart/cart_page.dart';
import '../screen/catalogues/catalogues_page.dart';
import '../screen/contact_us/contact_page.dart';
import '../screen/gallery/gallery_page.dart';
import '../screen/home/home_page.dart';
import '../screen/qr_redirect/qr_redirect_page.dart';
import 'app_routes.dart';

class AppPages {
  static final List<Route> routes = [
    Route(
      path: AppRoutes.home,
      title: 'DeepuPrakashan | Educational Books for Classes 1–12',
      builder: (context, state) => const HomePage(),
    ),
    Route(
      path: AppRoutes.about,
      title: 'DeepuPrakashan | About Us',
      builder: (context, state) => const AboutPage(),
    ),
    Route(
      path: AppRoutes.contact,
      title: 'DeepuPrakashan | Contact Us ',
      builder: (context, state) => const ContactPage(),
    ),
    Route(
      path: AppRoutes.blogs,
      title: ' DeepuPrakashan | Blogs & Events ',
      builder: (context, state) => const BlogsPage(),
    ),
    Route(
      path: AppRoutes.blogDetail,
      title: 'DeepuPrakashan | Blog ',
      builder: (context, state) => BlogDetailPage(
        slug: state.params['id'] ?? '',
      ),
    ),
    Route(
      path: AppRoutes.catalogues,
      title: 'DeepuPrakashan | Book Catalogues ',
      builder: (context, state) => const CataloguesPage(),
    ),
    Route(
      path: AppRoutes.gallery,
      title: 'DeepuPrakashan | Gallery ',
      builder: (context, state) => const GalleryPage(),
    ),
    Route(
      path: AppRoutes.cart,
      title: 'DeepuPrakashan | Cart ',
      builder: (context, state) => const CartPage(),
    ),
    Route(
      path: AppRoutes.qrRedirect,
      title: 'DeepuPrakashan | Redirecting...',
      builder: (context, state) => QrRedirectPage(
        code: state.params['code'] ?? '',
      ),
    ),
    Route(
      path: AppRoutes.wildcard,
      title: 'DeepuPrakashan | Educational Books',
      builder: (context, state) => const HomePage(),
    ),
  ];
}