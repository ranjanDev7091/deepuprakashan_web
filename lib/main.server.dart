library;
import 'dart:convert';
import 'dart:io';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;

import 'app.dart';
import 'main.server.options.dart';

void main() async {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8088;

  final handler = serveApp((request, render) {
    final reqUri = request.requestedUri;
    if (reqUri.path == '/qr' || reqUri.path.startsWith('/qr/')) {
      final query = reqUri.hasQuery ? '?${reqUri.query}' : '';
      final targetUrl = 'https://apis.deepuprakashan.com${reqUri.path}$query';
      return render(
        Document(
          title: 'Redirecting...',
          head: [
            meta(
              attributes: {
                'http-equiv': 'refresh',
                'content': '0;url=$targetUrl',
              },
            ),
            script(
              content: 'window.location.replace(${jsonEncode(targetUrl)});',
            ),
          ],
          body: text('Redirecting...'),
        ),
      );
    }

    return render(
      Document(
        title: 'DeepuPrakashan',
        head: [
          link(
            rel: 'icon',
            type: 'image/jpeg',
            href: '/logos/deepu_logo.jpeg',
          ),
          link(
            rel: 'shortcut icon',
            type: 'image/jpeg',
            href: '/logos/deepu_logo.jpeg',
          ),
          link(
            rel: 'apple-touch-icon',
            href: '/logos/deepu_logo.jpeg',
          ),
          link(
            href:
            'https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700;800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap',
            rel: 'stylesheet',
          ),
          link(
            href:
            'https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200',
            rel: 'stylesheet',
          ),
          link(
            href:
            'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css',
            rel: 'stylesheet',
          ),
          meta(name: 'viewport', content: 'width=device-width, initial-scale=1.0'),
          link(href: '/css/responsive_scale.css', rel: 'stylesheet'),
          link(href: '/css/dp_home.css', rel: 'stylesheet'),
          link(href: '/css/dp_about.css', rel: 'stylesheet'),
          link(href: '/css/dp_contact.css', rel: 'stylesheet'),
          link(href: '/css/dp_navbar.css', rel: 'stylesheet'),
          link(href: '/css/dp_app_banner.css', rel: 'stylesheet'),
          link(href: '/css/dp_footer.css', rel: 'stylesheet'),
          link(href: '/css/dp_blogs.css?v=2', rel: 'stylesheet'),
          link(href: '/css/dp_catalogues.css', rel: 'stylesheet'),
          link(href: '/css/dp_gallery.css', rel: 'stylesheet'),
          link(href: '/css/dp_cart.css', rel: 'stylesheet'),
        ],
        body: const App(),
      ),
    );
  });

  final server = await shelf_io.serve(
    handler,
    InternetAddress.anyIPv4,
    port,
  );

  print('Serving at http://${server.address.host}:${server.port}');
}