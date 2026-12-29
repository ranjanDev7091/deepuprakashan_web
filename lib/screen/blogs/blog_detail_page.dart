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

class BlogDetailPage extends StatelessComponent {
  final String slug;

  const BlogDetailPage({required this.slug, super.key});

  @override
  Component build(BuildContext context) {
    final post = BlogPost.bySlug(slug);

    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.blogs),
      _buildDetailHero(post),
      _buildDetailBody(post),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
    ]);
  }

  Component _buildDetailHero(BlogPost post) {
    return section(
      classes: 'dp-bdetail-hero',
      attributes: {
        'style':
        "position: relative; background-image: linear-gradient(rgba(15, 23, 42, 0.56), rgba(15, 23, 42, 0.64)), url('${post.imageUrl}'); background-size: cover; background-position: center; padding: 5.5rem 0; text-align: center; color: #FFFFFF;",
      },
      [
        div(
          classes: 'dp-container dp-bdetail-hero-inner',
          attributes: {
            'style':
            'display: flex; justify-content: center; align-items: center;',
          },
          [
            h1(
              classes: 'dp-bdetail-hero-title',
              attributes: {
                'style':
                "margin: 0; max-width: 58rem; font-family: 'Montserrat', sans-serif; font-size: 2.35rem; font-weight: 700; line-height: 1.25; color: #FFFFFF; text-transform: uppercase; white-space: normal; word-break: break-word; text-shadow: 0 0.15rem 0.65rem rgba(0, 0, 0, 0.35);",
              },
              [text(post.title)],
            ),
          ],
        ),
      ],
    );
  }

  Component _buildDetailBody(BlogPost post) {
    return section(
      classes: 'dp-bdetail-section',
      attributes: {
        'style': 'background: #FFFFFF; padding: 2.5rem 0 4rem 0;',
      },
      [
        div(
          classes: 'dp-container dp-bdetail-content',
          attributes: {
            'style': 'display: flex; flex-direction: column; gap: 0.75rem;',
          },
          [
            div(
              classes: 'dp-bdetail-title-row',
              attributes: {
                'style': 'white-space: normal; word-break: break-word;',
              },
              [
                RSText(
                  post.title,
                  style: TStyle.f20_B.styleWith(color: RSColor.dpTextDark),
                ),
              ],
            ),
            div(
              classes: 'dp-bdetail-meta',
              attributes: {
                'style':
                'display: flex; align-items: center; flex-wrap: wrap; gap: 0.65rem;',
              },
              [
                RSText(
                  post.date,
                  style: TStyle.f14_R.styleWith(color: RSColor.dpTextMuted),
                ),
                span(
                  classes: 'dp-bdetail-cat-badge',
                  attributes: {
                    'style':
                    'background: #6C757D; color: #FFFFFF; font-size: 0.74rem; font-weight: 700; padding: 0.22rem 0.6rem; border-radius: 0.25rem;',
                  },
                  [text(post.category)],
                ),
              ],
            ),
            div(
              classes: 'dp-bdetail-desc',
              attributes: {
                'style':
                'margin-top: 0.4rem; width: 100%; line-height: 1.7; white-space: normal; word-break: break-word;',
              },
              [
                RSText(
                  post.fullContent,
                  style: TStyle.f14_R.styleWith(color: RSColor.dpTextDark),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}