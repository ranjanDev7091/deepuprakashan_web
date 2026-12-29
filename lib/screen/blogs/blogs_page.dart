


import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../models/blog_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/dp_app_banner.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

@client
class BlogsPage extends StatefulComponent {
  const BlogsPage({super.key});

  @override
  State<BlogsPage> createState() => _BlogsPageState();
}

class _BlogsPageState extends State<BlogsPage> {
  String selectedCategory = 'Workshop';
  String searchQuery = '';
  int currentPage = 1;
  final int itemsPerPage = 4;

  final List<String> _categories = const ['Workshop', 'Exibation'];

  List<BlogPost> get _filteredBlogs {
    return BlogPost.allBlogs.where((post) {
      final matchesCategory = post.category == selectedCategory;
      final q = searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          post.title.toLowerCase().contains(q) ||
          post.excerpt.toLowerCase().contains(q) ||
          post.category.toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Component build(BuildContext context) {
    final filtered = _filteredBlogs;
    final totalPages =
    filtered.isEmpty ? 1 : (filtered.length / itemsPerPage).ceil();
    final safePage = currentPage.clamp(1, totalPages);
    final startIdx = (safePage - 1) * itemsPerPage;
    final paginated = filtered.skip(startIdx).take(itemsPerPage).toList();

    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.blogs),
      _buildHeroBanner(),
      _buildMainContent(paginated, filtered.length, safePage, totalPages),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
    ]);
  }

  // 1. HERO BANNER
  Component _buildHeroBanner() {
    return section(classes: 'dp-blogs-hero', [
      div(classes: 'dp-container dp-blogs-hero-inner', [
        div(classes: 'dp-blogs-breadcrumb', [
          a(href: AppRoutes.home, [text('Home')]),
          span([text('/')]),
          span(classes: 'current', [text('Blogs')]),
        ]),
        h1(classes: 'dp-blogs-hero-title', [text('Blogs')]),
        p(classes: 'dp-blogs-hero-sub', [
          text(
            'Stories, workshops, exhibitions, and educational insights from Deepu Prakashan.',
          ),
        ]),
      ]),
    ]);
  }

  // 2. TWO-COLUMN MAIN AREA (POSTS + SIDEBAR)
  Component _buildMainContent(
      List<BlogPost> posts,
      int totalCount,
      int safePage,
      int totalPages,
      ) {
    return section(classes: 'dp-blogs-section', [
      div(classes: 'dp-container dp-blogs-layout', [
        // LEFT: TABS + BLOG CARDS + PAGINATION
        div(classes: 'dp-blogs-main', [
          div(classes: 'dp-blogs-tabs-bar', [
            div(classes: 'dp-blogs-tabs', [
              for (final cat in _categories)
                button(
                  classes:
                  'dp-blog-tab ${selectedCategory == cat ? 'active' : ''}',
                  events: {
                    'click': (e) => setState(() {
                      selectedCategory = cat;
                      currentPage = 1;
                    }),
                  },
                  [text(cat)],
                ),
            ]),
            span(classes: 'dp-blogs-count', [
              text('$totalCount ${totalCount == 1 ? 'Article' : 'Articles'}'),
            ]),
          ]),

          if (posts.isEmpty)
            div(classes: 'dp-blogs-empty', [
              span(
                classes: 'material-symbols-outlined',
                attributes: {'style': 'font-size: 2.5rem; color: #024557;'},
                [text('article')],
              ),
              RSText(
                'No blogs available for this category.',
                style: TStyle.f16_S.styleWith(color: RSColor.dpTextDark),
              ),
              button(
                classes: 'dp-blogs-reset-btn',
                events: {
                  'click': (e) => setState(() {
                    selectedCategory = 'Workshop';
                    searchQuery = '';
                    currentPage = 1;
                  }),
                },
                [text('Reset Filters')],
              ),
            ])
          else ...[
            div(classes: 'dp-blogs-cards-grid', [
              for (final post in posts) _buildBlogCard(post),
            ]),
            _buildPagination(safePage, totalPages),
          ],
        ]),

        // RIGHT: STICKY SIDEBAR
        aside(classes: 'dp-blogs-sidebar', [
          // Search Box
          div(classes: 'dp-sidebar-card', [
            div(classes: 'dp-sidebar-title-wrap', [
              RSText('Search Blogs',
                  style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              div(classes: 'dp-sidebar-accent', []),
            ]),
            div(classes: 'dp-sidebar-search', [
              span(classes: 'material-symbols-outlined', [text('search')]),
              input(
                type: InputType.text,
                classes: 'dp-sidebar-search-input',
                value: searchQuery,
                onInput: (val) => setState(() {
                  searchQuery = val.toString();
                  currentPage = 1;
                }),
                attributes: {'placeholder': 'Search articles...'},
              ),
            ]),
          ]),

          // Recent Blogs Widget -> Click opens /blog/<slug>
          div(classes: 'dp-sidebar-card', [
            div(classes: 'dp-sidebar-title-wrap', [
              RSText('Recent Blogs',
                  style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              div(classes: 'dp-sidebar-accent', []),
            ]),
            div(classes: 'dp-recent-list', [
              for (final recent in BlogPost.allBlogs)
                a(
                  href: AppRoutes.blogDetailPath(recent.slug),
                  classes: 'dp-recent-item',
                  attributes: {'style': 'text-decoration: none;'},
                  [
                    img(
                      src: recent.imageUrl,
                      alt: recent.title,
                      classes: 'dp-recent-thumb',
                    ),
                    div(classes: 'dp-recent-info', [
                      div(classes: 'dp-recent-title', [text(recent.title)]),
                      div(classes: 'dp-recent-date', [
                        span(classes: 'material-symbols-outlined',
                            [text('calendar_today')]),
                        text(recent.date),
                      ]),
                    ]),
                  ],
                ),
            ]),
          ]),

          // Categories Quick Filter Widget
          div(classes: 'dp-sidebar-card', [
            div(classes: 'dp-sidebar-title-wrap', [
              RSText('Categories',
                  style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              div(classes: 'dp-sidebar-accent', []),
            ]),
            div(classes: 'dp-cat-pills', [
              for (final cat in _categories)
                button(
                  classes:
                  'dp-cat-pill ${selectedCategory == cat ? 'active' : ''}',
                  events: {
                    'click': (e) => setState(() {
                      selectedCategory = cat;
                      currentPage = 1;
                    }),
                  },
                  [text(cat)],
                ),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  // BLOG CARD -> Image, Title & READ MORE all open /blog/<slug>
  Component _buildBlogCard(BlogPost post) {
    final detailUrl = AppRoutes.blogDetailPath(post.slug);

    return article(classes: 'dp-bcard', [
      a(
        href: detailUrl,
        classes: 'dp-bcard-media',
        attributes: {'style': 'display: block; text-decoration: none;'},
        [
          img(src: post.imageUrl, alt: post.title, classes: 'dp-bcard-img'),
          span(classes: 'dp-bcard-badge', [text(post.category)]),
        ],
      ),
      div(classes: 'dp-bcard-body', [
        div(classes: 'dp-bcard-meta', [
          span(classes: 'dp-bcard-meta-item', [
            span(classes: 'material-symbols-outlined',
                [text('calendar_today')]),
            text(post.date),
          ]),
          span(classes: 'dp-bcard-meta-item', [
            span(classes: 'material-symbols-outlined', [text('visibility')]),
            text(post.views),
          ]),
          span(classes: 'dp-bcard-meta-item', [
            span(classes: 'material-symbols-outlined', [text('schedule')]),
            text(post.readTime),
          ]),
        ]),
        a(
          href: detailUrl,
          attributes: {'style': 'text-decoration: none;'},
          [
            h2(classes: 'dp-bcard-title', [text(post.title)]),
          ],
        ),
        p(classes: 'dp-bcard-excerpt', [text(post.excerpt)]),
        div(classes: 'dp-bcard-footer', [
          a(
            href: detailUrl,
            classes: 'dp-bcard-readmore',
            attributes: {'style': 'text-decoration: none;'},
            [
              text('READ MORE'),
              span(classes: 'material-symbols-outlined',
                  [text('arrow_forward')]),
            ],
          ),
        ]),
      ]),
    ]);
  }

  // PAGINATION BAR
  Component _buildPagination(int safePage, int totalPages) {
    return nav(classes: 'dp-pagination', [
      button(
        classes: 'dp-page-btn ${safePage == 1 ? 'disabled' : ''}',
        events: {
          'click': (e) {
            if (safePage > 1) setState(() => currentPage = 1);
          },
        },
        [text('First')],
      ),
      button(
        classes: 'dp-page-btn ${safePage == 1 ? 'disabled' : ''}',
        events: {
          'click': (e) {
            if (safePage > 1) setState(() => currentPage = safePage - 1);
          },
        },
        [text('Previous')],
      ),
      for (int p = 1; p <= totalPages; p++)
        button(
          classes: 'dp-page-btn num ${p == safePage ? 'active' : ''}',
          events: {'click': (e) => setState(() => currentPage = p)},
          [text('$p')],
        ),
      button(
        classes: 'dp-page-btn ${safePage == totalPages ? 'disabled' : ''}',
        events: {
          'click': (e) {
            if (safePage < totalPages) {
              setState(() => currentPage = safePage + 1);
            }
          },
        },
        [text('Next')],
      ),
      button(
        classes: 'dp-page-btn ${safePage == totalPages ? 'disabled' : ''}',
        events: {
          'click': (e) {
            if (safePage < totalPages) setState(() => currentPage = totalPages);
          },
        },
        [text('Last')],
      ),
    ]);
  }
}