class BlogPost {
  final String slug;
  final String title;
  final String category;
  final String date;
  final String views;
  final String readTime;
  final String excerpt;
  final String fullContent;
  final String imageUrl;

  const BlogPost({
    required this.slug,
    required this.title,
    required this.category,
    required this.date,
    required this.views,
    required this.readTime,
    required this.excerpt,
    required this.fullContent,
    required this.imageUrl,
  });

  static const List<BlogPost> allBlogs = [
    BlogPost(
      slug: 'annual_general_body_meeting_and_conference_of_principals',
      title: 'ANNUAL GENERAL BODY MEETING AND CONFERENCE OF PRINCIPALS',
      category: 'Workshop',
      date: 'September 19, 2024',
      views: '55',
      readTime: '3 min read',
      excerpt:
      'We attend the 46th Annual General Body Meeting and Conference of Principals held by the Association of Orissa ICSE Schools on September 15th and 16th, 2024, at Hotel Mayfair World Cup Village, Chhend, Rourkela.',
      fullContent:
      'We attend the 46th Annual General Body Meeting and Conference of Principals held by the Association of Orissa ICSE Schools on September 15th and 16th, 2024, at Hotel Mayfair World Cup Village, Chhend, Rourkela.',
      imageUrl: '/images/photo-collage.png_1.png',
    ),
  ];

  static BlogPost bySlug(String slug) {
    return allBlogs.firstWhere(
          (b) => b.slug == slug,
      orElse: () => allBlogs.first,
    );
  }
}