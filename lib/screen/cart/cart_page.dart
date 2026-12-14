

import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../routes/app_routes.dart';
import '../../widgets/dp_app_banner.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

@client
class CartPage extends StatefulComponent {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  static const String _facebook = 'https://www.facebook.com/deepuprakashanofficial';
  static const String _instagram = 'https://www.instagram.com/deepuprakashanofficial/';
  static const String _youtube = 'https://www.youtube.com/@deepuprakashanofficial';
  static const String _linkedin = 'https://www.linkedin.com/company/deepuprakashanofficial/';
  static const String _twitter = 'https://x.com/deepu_prakashan';

  String notifyEmail = '';
  bool isNotified = false;

  void _handleNotify(dynamic event) {
    event.preventDefault();
    if (notifyEmail.trim().isEmpty) return;
    setState(() {
      isNotified = true;
      notifyEmail = '';
    });
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.cart),
      section(classes: 'dp-cart-section', [
        div(classes: 'dp-container', [
          div(classes: 'dp-cart-card', [
            div(classes: 'dp-cart-icon-ring', [
              span(classes: 'material-symbols-outlined dp-cart-icon', [text('shopping_cart')]),
            ]),
            span(classes: 'dp-cart-pill', [text('ONLINE STORE LAUNCHING SOON')]),
            h1(classes: 'dp-cart-heading', [text('Coming Soon...')]),
            p(classes: 'dp-cart-sub', [
              text("We're working hard to get our online cart & checkout ready for you. Stay tuned for updates!"),
            ]),

            // Animated Progress Bar
            div(classes: 'dp-cart-progress', [
              div(classes: 'dp-cart-progress-fill', []),
            ]),

            // Notify Me Mini Form
            if (isNotified)
              div(classes: 'dp-cart-notified', [
                span(classes: 'material-symbols-outlined', [text('check_circle')]),
                text("Thanks! We'll notify you as soon as online ordering goes live."),
              ])
            else
              form(
                classes: 'dp-cart-notify-form',
                events: {'submit': _handleNotify},
                [
                  input(
                    type: InputType.email,
                    classes: 'dp-cart-input',
                    value: notifyEmail,
                    onInput: (val) => setState(() => notifyEmail = val.toString()),
                    attributes: {'placeholder': 'Enter your email for launch updates'},
                  ),
                  button(type: ButtonType.submit, classes: 'dp-cart-btn', [text('Notify Me')]),
                ],
              ),

            // Social Links + Back to Books
            div(classes: 'dp-cart-social', [
              a(
                href: _facebook,
                classes: 'dp-cart-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'Facebook'},
                [i(classes: 'fa-brands fa-facebook-f', [])],
              ),
              a(
                href: _instagram,
                classes: 'dp-cart-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'Instagram'},
                [i(classes: 'fa-brands fa-instagram', [])],
              ),
              a(
                href: _youtube,
                classes: 'dp-cart-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'YouTube'},
                [i(classes: 'fa-brands fa-youtube', [])],
              ),
              a(
                href: _linkedin,
                classes: 'dp-cart-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'LinkedIn'},
                [i(classes: 'fa-brands fa-linkedin-in', [])],
              ),
              a(
                href: _twitter,
                classes: 'dp-cart-social-btn',
                attributes: {'target': '_blank', 'rel': 'noopener noreferrer', 'title': 'X (Twitter)'},
                [i(classes: 'fa-brands fa-x-twitter', [])],
              ),
            ]),

            a(href: AppRoutes.catalogues, classes: 'dp-cart-back-link', [
              RSText('← Explore Our Catalogues in the meantime', style: TStyle.f14_S.styleWith(color: RSColor.dpNavy)),
            ]),
          ]),
        ]),
      ]),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
    ]);
  }
}
