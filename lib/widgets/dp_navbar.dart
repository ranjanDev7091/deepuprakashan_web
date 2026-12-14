

import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../constants/rs_color.dart';
import '../routes/app_routes.dart';
import 'style/rs_style.dart';
import 'style/rs_t_i_b.dart';

class DpNavbar extends StatefulComponent {
  final String activeRoute;

  const DpNavbar({required this.activeRoute, super.key});

  @override
  State<DpNavbar> createState() => _DpNavbarState();
}

class _DpNavbarState extends State<DpNavbar> {
  static const String _email = 'info@deepuprakashan.com';
  static const String _emailHref = 'mailto:info@deepuprakashan.com';
  static const String _phone = '0120-4121656';
  static const String _phoneHref = 'tel:01204121656';
  static const String _erpLogin = 'https://erp.deepuprakashan.com/#/login';
  static const String _logo = '/logos/deepu_logo.jpeg';
  static const String _facebook = 'https://www.facebook.com/deepuprakashanofficial';
  static const String _instagram = 'https://www.instagram.com/deepuprakashanofficial/';
  static const String _youtube = 'https://www.youtube.com/@deepuprakashanofficial';
  static const String _linkedin = 'https://www.linkedin.com/company/deepuprakashanofficial/';
  static const String _twitter = 'https://x.com/deepu_prakashan';

  bool isMobileMenuOpen = false;

  String _navClass(String route) =>
      component.activeRoute == route ? 'dp-nav-item active' : 'dp-nav-item';

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-header-sticky', [
      // 1. TOP INFO BAR (Stays visible on scroll)
      div(classes: 'dp-topbar', [
        div(classes: 'dp-container dp-topbar-inner', [
          div(classes: 'dp-topbar-left', [
            a(href: _emailHref, classes: 'dp-topbar-link', [
              span(classes: 'material-symbols-outlined', [text('mail')]),
              RSText(_email, style: TStyle.f12_R.styleWith(color: RSColor.white)),
            ]),
            a(href: _phoneHref, classes: 'dp-topbar-link', [
              span(classes: 'material-symbols-outlined', [text('call')]),
              RSText(_phone, style: TStyle.f12_R.styleWith(color: RSColor.white)),
            ]),
          ]),
          div(classes: 'dp-topbar-right', [
            a(
              href: _erpLogin,
              classes: 'dp-topbar-link',
              attributes: {'target': '_blank', 'rel': 'noopener noreferrer'},
              [
                RSText('Login', style: TStyle.f12_S.styleWith(color: RSColor.white)),
              ],
            ),
            RSText('|', style: TStyle.f12_R.styleWith(color: RSColor.white)),
            Link(
              to: AppRoutes.support,
              classes: 'dp-topbar-link',
              child: RSText('Support', style: TStyle.f12_S.styleWith(color: RSColor.white)),
            ),
          ]),
        ]),
      ]),

      // 2. MAIN NAVBAR
      header(classes: 'dp-navbar', [
        div(classes: 'dp-container dp-nav-inner', [
          Link(
            to: AppRoutes.home,
            classes: 'dp-brand',
            children: [
              img(src: _logo, alt: 'Deepu Prakashan', classes: 'dp-brand-logo'),
              RSText('Deepu Prakashan', style: TStyle.f20_B.styleWith(color: RSColor.dpTextDark)),
            ],
          ),
          div(classes: 'dp-nav-right-group', [
            nav(classes: 'dp-nav-pill', [
              Link(to: AppRoutes.home, classes: _navClass(AppRoutes.home), child: text('Home')),
              Link(to: AppRoutes.about, classes: _navClass(AppRoutes.about), child: text('About')),
              Link(to: AppRoutes.contact, classes: _navClass(AppRoutes.contact), child: text('Contact us')),
              Link(to: AppRoutes.blogs, classes: _navClass(AppRoutes.blogs), child: text('Blogs')),
              Link(to: AppRoutes.catalogues, classes: _navClass(AppRoutes.catalogues), child: text('Catalogues')),
              Link(to: AppRoutes.gallery, classes: _navClass(AppRoutes.gallery), child: text('Gallery')),
              Link(
                to: AppRoutes.cart,
                classes: _navClass(AppRoutes.cart),
                child: span(classes: 'material-symbols-outlined', [text('shopping_cart')]),
              ),
            ]),
            div(classes: 'dp-nav-social', [
              a(
                href: _facebook,
                classes: 'dp-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'Facebook'},
                [i(classes: 'fa-brands fa-facebook-f', [])],
              ),
              a(
                href: _instagram,
                classes: 'dp-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'Instagram'},
                [i(classes: 'fa-brands fa-instagram', [])],
              ),
              a(
                href: _youtube,
                classes: 'dp-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'YouTube'},
                [i(classes: 'fa-brands fa-youtube', [])],
              ),
              a(
                href: _linkedin,
                classes: 'dp-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'LinkedIn'},
                [i(classes: 'fa-brands fa-linkedin-in', [])],
              ),
              a(
                href: _twitter,
                classes: 'dp-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'X (Twitter)'},
                [i(classes: 'fa-brands fa-x-twitter', [])],
              ),
              a(
                href: _emailHref,
                classes: 'dp-social-btn',
                attributes: {'title': 'Email'},
                [i(classes: 'fa-regular fa-envelope', [])],
              ),
            ]),
          ]),
          button(
            type: ButtonType.button,
            classes: 'dp-hamburger',
            onClick: () => setState(() => isMobileMenuOpen = !isMobileMenuOpen),
            [span(classes: 'material-symbols-outlined', [text(isMobileMenuOpen ? 'close' : 'menu')])],
          ),
        ]),
        if (isMobileMenuOpen)
          div(classes: 'dp-mobile-menu', [
            Link(to: AppRoutes.home, classes: _navClass(AppRoutes.home), child: text('Home')),
            Link(to: AppRoutes.about, classes: _navClass(AppRoutes.about), child: text('About')),
            Link(to: AppRoutes.contact, classes: _navClass(AppRoutes.contact), child: text('Contact us')),
            Link(to: AppRoutes.blogs, classes: _navClass(AppRoutes.blogs), child: text('Blogs')),
            Link(to: AppRoutes.catalogues, classes: _navClass(AppRoutes.catalogues), child: text('Catalogues')),
            Link(to: AppRoutes.gallery, classes: _navClass(AppRoutes.gallery), child: text('Gallery')),
            Link(to: AppRoutes.cart, classes: _navClass(AppRoutes.cart), child: text('Cart')),
          ]),
      ]),
    ]);
  }
}