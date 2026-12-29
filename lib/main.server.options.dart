// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:deepuprakashan_web/constants/theme.dart' as _theme;
import 'package:deepuprakashan_web/screen/about_us/about_page.dart'
    as _about_page;
import 'package:deepuprakashan_web/screen/blogs/blogs_page.dart' as _blogs_page;
import 'package:deepuprakashan_web/screen/cart/cart_page.dart' as _cart_page;
import 'package:deepuprakashan_web/screen/catalogues/catalogues_page.dart'
    as _catalogues_page;
import 'package:deepuprakashan_web/screen/contact_us/contact_page.dart'
    as _contact_page;
import 'package:deepuprakashan_web/screen/gallery/gallery_page.dart'
    as _gallery_page;
import 'package:deepuprakashan_web/screen/home/home_page.dart' as _home_page;
import 'package:deepuprakashan_web/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _about_page.AboutPage: ClientTarget<_about_page.AboutPage>('about_page'),
    _blogs_page.BlogsPage: ClientTarget<_blogs_page.BlogsPage>('blogs_page'),
    _cart_page.CartPage: ClientTarget<_cart_page.CartPage>('cart_page'),
    _catalogues_page.CataloguesPage:
        ClientTarget<_catalogues_page.CataloguesPage>('catalogues_page'),
    _contact_page.ContactPage: ClientTarget<_contact_page.ContactPage>(
      'contact_page',
    ),
    _gallery_page.GalleryPage: ClientTarget<_gallery_page.GalleryPage>(
      'gallery_page',
    ),
    _home_page.HomePage: ClientTarget<_home_page.HomePage>('home_page'),
  },
  styles: () => [..._theme.styles, ..._app.App.styles],
);
