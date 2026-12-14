

import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../constants/rs_color.dart';
import 'style/rs_style.dart';
import 'style/rs_t_i_b.dart';

class DpAppBanner extends StatelessComponent {
  static const String _googlePlayBadge =
      'https://upload.wikimedia.org/wikipedia/commons/7/78/Google_Play_Store_badge_EN.svg';
  static const String _qrCodeImg = '/images/qr_code.png';
  static const String _appScreen1 = '/images/appimage1.jpg';
  static const String _appScreen2 = '/images/appimage2.jpg';

  final bool showHeading;

  const DpAppBanner({this.showHeading = false, super.key});

  @override
  Component build(BuildContext context) {
    return section(classes: 'dp-app-banner', [
      div(classes: 'dp-container dp-app-grid', [
        div(classes: 'dp-qr-col', [
          if (showHeading)
            div(classes: 'dp-app-heading', [
              RSText('Download Mobile App', style: TStyle.f20_B.styleWith(color: RSColor.dpTextDark)),
            ]),
          img(src: _googlePlayBadge, alt: 'Get it on Google Play', classes: 'dp-play-badge'),
          img(src: _qrCodeImg, alt: 'Scan QR Code', classes: 'dp-qr-img'),
        ]),
        div(classes: 'dp-app-screens', [
          img(src: _appScreen1, alt: 'App Screen 1', classes: 'dp-phone-mock'),
          img(src: _appScreen2, alt: 'App Screen 2', classes: 'dp-phone-mock'),
        ]),
      ]),
    ]);
  }
}