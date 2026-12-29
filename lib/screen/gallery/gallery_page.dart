


import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../routes/app_routes.dart';
import '../../widgets/dp_app_banner.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

class _GalleryItem {
  final String title;
  final String category;
  final String imageUrl;

  const _GalleryItem({
    required this.title,
    required this.category,
    required this.imageUrl,
  });
}

@client
class GalleryPage extends StatefulComponent {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  static const String _galleryImg1 = '/images/gallery1.jfif';
  static const String _galleryImg2 = '/images/gallery2.jfif';
  static const String _galleryImg3 = '/images/gallery3.jpg';
  static const String _galleryImg4 = '/images/gallery4.jpg';

  String selectedCategory = 'All';
  int? lightboxIndex;

  final List<String> _categories = const ['All', 'Our Office', 'Foundation Day'];

  // Future API integration: Replace with ApiService.getGallery()
  final List<_GalleryItem> _items = const [
    _GalleryItem(title: 'Our Noida Office Entry Cabin', category: 'Our Office', imageUrl: _galleryImg1),
    _GalleryItem(title: 'Office Hall', category: 'Our Office', imageUrl: _galleryImg2),
    _GalleryItem(title: 'Happy Teacher Day', category: 'Our Office', imageUrl: _galleryImg4),
    _GalleryItem(title: '10th Foundation Day Celebration', category: 'Foundation Day', imageUrl: _galleryImg3),
  ];

  List<_GalleryItem> get _filtered => selectedCategory == 'All'
      ? _items
      : _items.where((i) => i.category == selectedCategory).toList();

  @override
  Component build(BuildContext context) {
    final visible = _filtered;

    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.gallery),
      _buildHero(),
      _buildGalleryBody(visible),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
      if (lightboxIndex != null && lightboxIndex! < visible.length)
        _buildLightbox(visible),
    ]);
  }

  Component _buildHero() {
    return section(classes: 'dp-gal-hero', [
      div(classes: 'dp-container dp-gal-hero-inner', [
        div(classes: 'dp-gal-breadcrumb', [
          a(href: AppRoutes.home, [text('Home')]),
          span([text('/')]),
          span(classes: 'current', [text('Gallery')]),
        ]),
        h1(classes: 'dp-gal-title', [text('Our Gallery')]),
        p(classes: 'dp-gal-sub', [
          text('Moments from our Noida office, workshops, and milestone celebrations.'),
        ]),
      ]),
    ]);
  }

  Component _buildGalleryBody(List<_GalleryItem> visible) {
    final groups = selectedCategory == 'All'
        ? ['Our Office', 'Foundation Day']
        : [selectedCategory];

    return section(classes: 'dp-gal-section', [
      div(classes: 'dp-container', [
        // Filter Pills
        div(classes: 'dp-gal-filters', [
          for (final cat in _categories)
            button(
              classes: 'dp-gal-pill ${selectedCategory == cat ? 'active' : ''}',
              events: {
                'click': (e) => setState(() {
                  selectedCategory = cat;
                  lightboxIndex = null;
                }),
              },
              [text(cat)],
            ),
        ]),

        // Grouped Sections
        for (final group in groups)
          div(classes: 'dp-gal-group-card', [
            div(classes: 'dp-gal-group-head', [
              RSText(group, style: TStyle.f22_B.styleWith(color: RSColor.dpNavy)),
              div(classes: 'dp-gal-group-line', []),
            ]),
            div(classes: 'dp-gal-grid', [
              for (final item in visible.where((e) => e.category == group))
                div(
                  classes: 'dp-gal-item',
                  events: {
                    'click': (e) => setState(() => lightboxIndex = visible.indexOf(item)),
                  },
                  [
                    div(classes: 'dp-gal-img-box', [
                      img(src: item.imageUrl, alt: item.title, classes: 'dp-gal-img'),
                      div(classes: 'dp-gal-overlay', [
                        span(classes: 'material-symbols-outlined', [text('zoom_in')]),
                      ]),
                    ]),
                    div(classes: 'dp-gal-caption', [
                      RSText(item.title, style: TStyle.f14_S.styleWith(color: RSColor.dpTextDark)),
                    ]),
                  ],
                ),
            ]),
          ]),
      ]),
    ]);
  }

  Component _buildLightbox(List<_GalleryItem> visible) {
    final current = visible[lightboxIndex!];
    return div(
      classes: 'dp-lb-overlay',
      events: {'click': (e) => setState(() => lightboxIndex = null)},
      [
        div(
          classes: 'dp-lb-box',
          events: {'click': (e) => e.stopPropagation()},
          [
            button(
              classes: 'dp-lb-close',
              events: {'click': (e) => setState(() => lightboxIndex = null)},
              [span(classes: 'material-symbols-outlined', [text('close')])],
            ),
            img(src: current.imageUrl, alt: current.title, classes: 'dp-lb-img'),
            div(classes: 'dp-lb-bar', [
              div([
                div(classes: 'dp-lb-title', [text(current.title)]),
                div(classes: 'dp-lb-cat', [text(current.category)]),
              ]),
              div(classes: 'dp-lb-nav', [
                button(
                  classes: 'dp-lb-btn',
                  events: {
                    'click': (e) => setState(() =>
                    lightboxIndex = (lightboxIndex! - 1 + visible.length) % visible.length),
                  },
                  [span(classes: 'material-symbols-outlined', [text('chevron_left')])],
                ),
                button(
                  classes: 'dp-lb-btn',
                  events: {
                    'click': (e) => setState(() =>
                    lightboxIndex = (lightboxIndex! + 1) % visible.length),
                  },
                  [span(classes: 'material-symbols-outlined', [text('chevron_right')])],
                ),
              ]),
            ]),
          ],
        ),
      ],
    );
  }
}