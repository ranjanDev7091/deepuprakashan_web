

import 'dart:async';
import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../constants/rs_color.dart';
import '../routes/app_routes.dart';
import 'style/rs_style.dart';
import 'style/rs_t_i_b.dart';

class DpFooter extends StatefulComponent {
  const DpFooter({super.key});

  @override
  State<DpFooter> createState() => _DpFooterState();
}

class _DpFooterState extends State<DpFooter> {
  static const String _email = 'info@deepuprakashan.com';
  static const List<String> _footerImages = [
    '/images/f1.jpeg',
    '/images/f2.jpeg',
    '/images/f3.jpeg',
    '/images/f4.jpeg',
    '/images/f5.jpeg',
  ];

  int _currentIndex = 0;
  Timer? _slideTimer;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _slideTimer = Timer.periodic(const Duration(seconds: 3), (_) {
        if (mounted) {
          setState(() {
            _currentIndex = (_currentIndex + 1) % _footerImages.length;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _slideTimer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return footer(classes: 'dp-footer', [
      div(classes: 'dp-container', [
        div(classes: 'dp-footer-grid', [
          div([
            RSText('Connect with us', style: TStyle.f18_B.styleWith(color: RSColor.white)),
            div(classes: 'dp-footer-info-list', [
              div([
                RSText('Registered Office:', style: TStyle.f12_B.styleWith(color: RSColor.white)),
                div([
                  RSText('4675/21, Ansari Road, Darya Ganj, New Delhi-110002',
                      style: TStyle.f12_R.styleWith(color: RSColor.dpFooterText)),
                ]),
              ]),
              div([
                RSText('Corporate & Sales Office:', style: TStyle.f12_B.styleWith(color: RSColor.white)),
                div([
                  RSText('H-83, Sector-63, Noida-201301 (U.P.)',
                      style: TStyle.f12_R.styleWith(color: RSColor.dpFooterText)),
                ]),
              ]),
              div([
                RSText('Phone:', style: TStyle.f12_B.styleWith(color: RSColor.white)),
                div([
                  RSText('0120-4121656, 4129019, 4129020',
                      style: TStyle.f12_R.styleWith(color: RSColor.dpFooterText)),
                ]),
              ]),
              div([
                RSText('Email:', style: TStyle.f12_B.styleWith(color: RSColor.white)),
                div([
                  RSText(_email, style: TStyle.f12_R.styleWith(color: RSColor.dpFooterText)),
                ]),
              ]),
            ]),
          ]),
          div([
            RSText('Useful links', style: TStyle.f18_B.styleWith(color: RSColor.white)),
            div(classes: 'dp-footer-links-2col', [
              a(href: AppRoutes.privacy, [text('Privacy Policy')]),
              a(href: AppRoutes.gallery, [text('Gallery')]),
              a(href: AppRoutes.terms, [text('Terms and Conditions')]),
              a(href: AppRoutes.career, [text('Career')]),
              a(href: AppRoutes.contact, [text('Contact Us')]),
              a(href: AppRoutes.catalogues, [text('Catalogues')]),
              a(href: AppRoutes.about, [text('About us')]),
              a(href: AppRoutes.team, [text('Team Members')]),
              a(href: AppRoutes.blogs, [text('Blogs')]),
            ]),
          ]),
          div(classes: 'dp-footer-app-box', [
            img(
              src: _footerImages[_currentIndex],
              alt: 'Deepu App ${_currentIndex + 1}',
              classes: 'dp-footer-app-img dp-footer-slide-fade',
            ),
          ]),
        ]),
        div(classes: 'dp-footer-bottom', [
          span([text('© 2026 Deepu Prakashan')]),
          span([text('Deepu Prakashan Educational Books')]),
        ]),
      ]),
    ]);
  }
}