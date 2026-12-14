// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:deepuprakashan_web/screen/about_us/about_page.dart'
    deferred as _about_page;
import 'package:deepuprakashan_web/screen/blogs/blogs_page.dart'
    deferred as _blogs_page;
import 'package:deepuprakashan_web/screen/cart/cart_page.dart'
    deferred as _cart_page;
import 'package:deepuprakashan_web/screen/catalogues/catalogues_page.dart'
    deferred as _catalogues_page;
import 'package:deepuprakashan_web/screen/contact_us/contact_page.dart'
    deferred as _contact_page;
import 'package:deepuprakashan_web/screen/gallery/gallery_page.dart'
    deferred as _gallery_page;
import 'package:deepuprakashan_web/screen/home/home_page.dart'
    deferred as _home_page;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'about_page': ClientLoader(
      (p) => _about_page.AboutPage(),
      loader: _about_page.loadLibrary,
    ),
    'blogs_page': ClientLoader(
      (p) => _blogs_page.BlogsPage(),
      loader: _blogs_page.loadLibrary,
    ),
    'cart_page': ClientLoader(
      (p) => _cart_page.CartPage(),
      loader: _cart_page.loadLibrary,
    ),
    'catalogues_page': ClientLoader(
      (p) => _catalogues_page.CataloguesPage(),
      loader: _catalogues_page.loadLibrary,
    ),
    'contact_page': ClientLoader(
      (p) => _contact_page.ContactPage(),
      loader: _contact_page.loadLibrary,
    ),
    'gallery_page': ClientLoader(
      (p) => _gallery_page.GalleryPage(),
      loader: _gallery_page.loadLibrary,
    ),
    'home_page': ClientLoader(
      (p) => _home_page.HomePage(),
      loader: _home_page.loadLibrary,
    ),
  },
);
