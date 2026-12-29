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
class AboutPage extends StatelessComponent {
  const AboutPage({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.about),
      _buildAboutContent(),
      const DpAppBanner(showHeading: true),
      const DpFooter(),
    ]);
  }

  // ABOUT US MAIN CONTENT
  Component _buildAboutContent() {
    return section(classes: 'dp-about-section', [
      div(classes: 'dp-container', [
        div(classes: 'dp-about-header', [
          RSText('About us', style: TStyle.f32_B.styleWith(color: RSColor.dpTextDark)),
        ]),
        div(classes: 'dp-about-content', [
          p(classes: 'dp-about-para', [
            text('Deepu Prakashan is a leading '),
            strong([text('educational publishing house')]),
            text(' committed to providing high-quality and comprehensive learning materials for students in '),
            strong([text('classes 1-12')]),
            text(
              ' across all subjects. The books and educational aids have been updated with the latest National Educational Policy (NEP) 2020 and National Curriculum Framework (NCF) 2023 standards, 21st Century Skills and the United Nations Sustainable Development Goals.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'We feel that through the continuous hard work of our professional team members, our publications lead the students to a ',
            ),
            strong([text('friendly approach')]),
            text(' of teaching with a systematic pattern, and they are committed to excellence in education.'),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'We believe in catering to diverse learning styles and abilities. Our materials incorporate inclusive practices, making education accessible to all students, irrespective of their background or learning preferences.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'Recognising the interdisciplinary nature of knowledge, our publication seamlessly integrates subjects, promoting a holistic understanding of concepts and fostering connections between different fields of study.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'Deepu Prakashan is at the forefront of digital education. To enhance the learning experience in line with the digital transformation that the National Education Policy 2020 advocates, we provide a variety of digital resources in addition to print materials, such as e-books, interactive multimedia content, and online assessments.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              "We understand the pivotal role of educators in shaping students' academic journeys. Deepu Prakashan provides comprehensive teacher support materials, including lesson plans, assessment tools, and professional development resources, to facilitate effective teaching and learning outcomes.",
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'The books are prepared after a healthy discussion and in the intensive care of selected educationists and authors from all around India. Through our publications, we are educating students for success in a changing world. We have more than 300 titles, and we are also catering books to more than 3000 reputed public and private institutions.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'We actively seek feedback from educators, students, and educational experts to continually improve our materials. This iterative process ensures that our publications evolve with the changing educational landscape and emerging needs.',
            ),
          ]),
          p(classes: 'dp-about-para', [
            text(
              'We always welcome your precious suggestions, as improvement is a continuous process, as someone has well said, together we make the difference.',
            ),
          ]),
        ]),
      ]),
    ]);
  }
}