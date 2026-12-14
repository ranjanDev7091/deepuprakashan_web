

import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../constants/rs_u.dart';
import '../../routes/app_routes.dart';
import '../../widgets/dp_app_banner.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

@client
class CataloguesPage extends StatefulComponent {
  const CataloguesPage({super.key});

  @override
  State<CataloguesPage> createState() => _CataloguesPageState();
}

class _CataloguesPageState extends State<CataloguesPage> {
  static String get _catalogUrl =>
      '${ApiConstants.mediaBaseUrl}/static/catalog/Catalogue.pdf';

  final List<(String, String, String)> _highlights = const [
    ('auto_stories', 'Classes 1 to 12', 'Complete CBSE & ICSE curriculum coverage across all subjects.'),
    ('verified', 'NEP 2020 & NCF 2023', 'Updated pedagogy with 21st-century skills & activity-based learning.'),
    ('qr_code_scanner', 'QR E-Resources', 'Interactive multimedia lessons & assessments via DeepuDigital App.'),
  ];

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.catalogues),
      _buildHero(),
      _buildMainShowcase(),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
    ]);
  }

  Component _buildHero() {
    return section(classes: 'dp-cat-hero', [
      div(classes: 'dp-container dp-cat-hero-inner', [
        div(classes: 'dp-cat-breadcrumb', [
          a(href: AppRoutes.home, [text('Home')]),
          span([text('/')]),
          span(classes: 'current', [text('Catalogues')]),
        ]),
        h1(classes: 'dp-cat-title', [text('Our Catalog')]),
        p(classes: 'dp-cat-sub', [
          text('Comprehensive K-12 educational books crafted for modern Indian classrooms.'),
        ]),
      ]),
    ]);
  }

  Component _buildMainShowcase() {
    return section(classes: 'dp-cat-section', [
      div(classes: 'dp-container', [
        div(classes: 'dp-cat-card', [
          // Left: Animated 3D Floating Book Visual
          div(classes: 'dp-cat-visual', [
            div(classes: 'dp-cat-book-badge', [text('LATEST EDITION')]),
            div(classes: 'dp-cat-book-box', [
              span(classes: 'material-symbols-outlined dp-cat-book-icon', [text('menu_book')]),
              div(classes: 'dp-cat-book-label', [text('Deepu Prakashan')]),
              div(classes: 'dp-cat-book-sub', [text('Book 1 – Book 12')]),
            ]),
          ]),

          // Right: Description & CTA
          div(classes: 'dp-cat-content', [
            span(classes: 'dp-cat-eyebrow', [text('OFFICIAL ACADEMIC CATALOGUE')]),
            RSText(
              'Explore Our Extensive Book Collection',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark),
            ),
            p(classes: 'dp-cat-desc', [
              text(
                "Explore our extensive catalog featuring a wide range of books, from foundational texts to advanced volumes. Whether you're looking for introductory guides or in-depth studies, we offer a comprehensive selection covering topics from Book 1 to Book 12. Find the perfect book to suit your interests and expand your knowledge.",
              ),
            ]),
            div(classes: 'dp-cat-actions', [
              a(
                href: _catalogUrl,
                classes: 'dp-cat-btn-primary',
                attributes: {
                  'target': '_blank',
                  'rel': 'noopener noreferrer',
                },
                [
                  span(classes: 'material-symbols-outlined', [text('visibility')]),
                  text('View Catalog'),
                ],
              ),
              a(href: AppRoutes.contact, classes: 'dp-cat-btn-outline', [
                span(classes: 'material-symbols-outlined', [text('mail')]),
                text('Request Specimen'),
              ]),
            ]),
          ]),
        ]),

        // 3 Feature Highlights
        div(classes: 'dp-cat-highlights', [
          for (final item in _highlights)
            div(classes: 'dp-cat-hl-card', [
              span(classes: 'material-symbols-outlined dp-cat-hl-icon', [text(item.$1)]),
              RSText(item.$2, style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              p(classes: 'dp-cat-hl-text', [text(item.$3)]),
            ]),
        ]),
      ]),
    ]);
  }
}