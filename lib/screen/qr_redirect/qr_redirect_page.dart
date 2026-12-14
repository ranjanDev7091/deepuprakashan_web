import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class QrRedirectPage extends StatelessComponent {
  final String code;

  const QrRedirectPage({super.key, required this.code});

  @override
  Component build(BuildContext context) {
    final fallbackUrl = 'https://apis.deepuprakashan.com/qr/$code';
    return div(
      attributes: {
        'style':
        'display:flex;flex-direction:column;align-items:center;justify-content:center;min-height:100vh;font-family:sans-serif;gap:0.75rem;',
      },
      [
        p([text('Redirecting to Deepu Prakashan e-Resources...')]),
        a(href: fallbackUrl, [text('Click here if not redirected automatically')]),
        script(
          content:
          "window.location.replace('https://apis.deepuprakashan.com' + window.location.pathname + window.location.search);",
        ),
      ],
    );
  }
}