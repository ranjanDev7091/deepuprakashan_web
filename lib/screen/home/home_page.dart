

import 'dart:async';
import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';
import '../../constants/rs_color.dart';
import '../../models/book_model.dart';
import '../../models/category_model.dart';
import '../../models/class_model.dart';
import '../../routes/app_routes.dart';
import '../../services/Api_Service.dart';
import '../../widgets/dp_app_banner.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

@client
class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return const _HomeContent();
  }
}

class _HomeContent extends StatefulComponent {
  const _HomeContent();

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  static const List<String> _heroVideos = [
    '/videos/add_video_1.mp4',
    '/videos/add_video_2.mp4',
    '/videos/add_video_3.mp4',
  ];

  static const String _blogImg1 = '/images/photo-collage.png_1.png';
  static const String _teamAvatar =
      'https://cdn-icons-png.flaticon.com/512/4140/4140048.png';
  static const String _contactPhoneImg =
      'https://images.unsplash.com/photo-1523966211575-eb4a01e7dd51?w=600&q=80';
  static const String _galleryImg1 = '/images/gallery1.jfif';
  static const String _galleryImg2 = '/images/gallery2.jfif';
  static const String _galleryImg3 = '/images/gallery3.jpg';

  int activeVideoIndex = 0;
  int selectedCategoryId = 0;
  int selectedClassId = 0;
  int? _openDownloadBookId;

  List<CategoryModel> _categories = [];
  List<ClassModel> _classes = [];
  List<BookModel> _books = [];
  bool _isLoadingFilters = true;
  bool _isLoadingBooks = false;
  Timer? _autoSlideTimer;

  // Contact form state
  String _contactName = '';
  String _contactPhone = '';
  String _contactEmail = '';
  String _contactMessage = '';

  bool _isSubmittingContact = false;
  String? _contactFeedback;
  bool _contactSuccess = false;
  String? _nameError;
  String? _phoneError;
  String? _emailError;
  String? _messageError;
  int _formResetKey = 0;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _startAutoSlide();
      _loadInitialData();
    }
  }

  Future<void> _loadInitialData() async {
    if (mounted) {
      setState(() => _isLoadingFilters = true);
    }

    final results = await Future.wait([
      ApiService.fetchCategories(),
      ApiService.fetchClasses(),
    ]);

    final apiCategories = results[0] as List<CategoryModel>;
    final apiClasses = results[1] as List<ClassModel>;

    if (mounted) {
      setState(() {
        _categories = apiCategories;
        if (apiCategories.isNotEmpty) {
          selectedCategoryId = apiCategories.first.id;
        }
        _classes = apiClasses;
        if (apiClasses.isNotEmpty) {
          selectedClassId = apiClasses.first.id;
        }
        _isLoadingFilters = false;
      });
    }

    if (selectedCategoryId != 0 && selectedClassId != 0) {
      await _loadBooks();
    }
  }

  Future<void> _loadBooks() async {
    if (!mounted || selectedCategoryId == 0 || selectedClassId == 0) return;
    setState(() {
      _isLoadingBooks = true;
      _openDownloadBookId = null;
    });

    final result = await ApiService.fetchBooksByClass(
      classId: selectedClassId,
      categoryId: selectedCategoryId,
    );

    if (mounted) {
      setState(() {
        _books = result;
        _isLoadingBooks = false;
      });
    }
  }

  void _onBoardChange(int categoryId) {
    if (selectedCategoryId == categoryId) return;
    setState(() => selectedCategoryId = categoryId);
    _loadBooks();
  }

  void _onClassChange(int classId) {
    if (selectedClassId == classId) return;
    setState(() => selectedClassId = classId);
    _loadBooks();
  }

  void _toggleDownloadMenu(int bookId) {
    setState(() {
      _openDownloadBookId = (_openDownloadBookId == bookId) ? null : bookId;
    });
  }

  // Future<void> _handleContactSubmit(dynamic event) async {
  //   event.preventDefault();
  //   if (_isSubmittingContact) return;
  //
  //   if (_contactName.trim().isEmpty ||
  //       _contactPhone.trim().isEmpty ||
  //       _contactEmail.trim().isEmpty ||
  //       _contactMessage.trim().isEmpty) {
  //     setState(() {
  //       _contactSuccess = false;
  //       _contactFeedback = 'Please fill all fields before submitting.';
  //     });
  //     return;
  //   }
  //
  //   setState(() {
  //     _isSubmittingContact = true;
  //     _contactFeedback = null;
  //   });
  //
  //   await Future.delayed(const Duration(milliseconds: 500));
  //
  //   if (mounted) {
  //     setState(() {
  //       _isSubmittingContact = false;
  //       _contactSuccess = true;
  //       _contactFeedback = 'Thank you! Your enquiry has been submitted.';
  //       _contactName = '';
  //       _contactPhone = '';
  //       _contactEmail = '';
  //       _contactMessage = '';
  //     });
  //   }
  // }


  bool _validateContactForm() {
    final name = _contactName.trim();
    final phone = _contactPhone.trim();
    final email = _contactEmail.trim();
    final message = _contactMessage.trim();

    String? nameErr;
    String? phoneErr;
    String? emailErr;
    String? msgErr;

    if (name.isEmpty) {
      nameErr = 'Name is required.';
    } else if (name.length < 2) {
      nameErr = 'Please enter at least 2 characters.';
    }

    if (phone.isEmpty) {
      phoneErr = 'Phone number is required.';
    } else if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(phone)) {
      phoneErr = 'Enter a valid 10-digit Indian mobile number.';
    }

    if (email.isEmpty) {
      emailErr = 'Email address is required.';
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      emailErr = 'Enter a valid email address.';
    }

    if (message.isEmpty) {
      msgErr = 'Message is required.';
    } else if (message.length < 5) {
      msgErr = 'Please enter at least 5 characters.';
    }

    setState(() {
      _nameError = nameErr;
      _phoneError = phoneErr;
      _emailError = emailErr;
      _messageError = msgErr;
    });

    return nameErr == null &&
        phoneErr == null &&
        emailErr == null &&
        msgErr == null;
  }

  Future<void> _handleContactSubmit(dynamic event) async {
    event?.preventDefault();
    if (_isSubmittingContact) return;

    setState(() => _contactFeedback = null);

    if (!_validateContactForm()) return;

    setState(() => _isSubmittingContact = true);

    final apiMessage = await ApiService.saveContact(
      name: _contactName.trim(),
      phone: _contactPhone.trim(),
      email: _contactEmail.trim(),
      message: _contactMessage.trim(),
    );

    if (mounted) {
      setState(() {
        _isSubmittingContact = false;
        if (apiMessage != null && apiMessage.isNotEmpty) {
          _contactSuccess = true;
          _contactFeedback = apiMessage;
          _contactName = '';
          _contactPhone = '';
          _contactEmail = '';
          _contactMessage = '';
          _formResetKey++;
          _nameError = null;
          _phoneError = null;
          _emailError = null;
          _messageError = null;
        } else {
          _contactSuccess = false;
          _contactFeedback = 'Unable to submit enquiry. Please try again.';
        }
      });
    }
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (mounted) {
        setState(() {
          activeVideoIndex = (activeVideoIndex + 1) % _heroVideos.length;
        });
      }
    });
  }

  void _goToVideo(int index) {
    setState(() => activeVideoIndex = index);
    _startAutoSlide();
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.home),
      _buildHeroVideoSlider(),
      _buildDiscoverBooks(),
      _buildAuthorBenefits(),
      _buildLatestBlogs(),
      _buildStatsBar(),
      _buildOurTeam(),
      _buildContactSection(),
      _buildExploreCatalogue(),
      _buildGallery(),
      const DpAppBanner(),
      const DpFooter(),
    ]);
  }

  // 1. HERO ANIMATION VIDEO SLIDER
  Component _buildHeroVideoSlider() {
    return section(classes: 'dp-hero', [
      div(classes: 'dp-hero-slides', [
        for (int i = 0; i < _heroVideos.length; i++)
          video(
            classes: 'dp-hero-video ${i == activeVideoIndex ? 'active' : ''}',
            src: _heroVideos[i],
            autoplay: true,
            loop: true,
            muted: true,
            controls: false,
            attributes: {
              'playsinline': 'true',
              'muted': 'true',
              'autoplay': 'true',
              'loop': 'true',
            },
            [],
          ),
      ]),
      div(
        classes: 'dp-hero-dots',
        List.generate(_heroVideos.length, (i) {
          return button(
            type: ButtonType.button,
            classes: 'dp-dot ${i == activeVideoIndex ? 'active' : ''}',
            onClick: () => _goToVideo(i),
            [],
          );
        }),
      ),
    ]);
  }

  // 2. DISCOVER OUR BOOKS
  Component _buildDiscoverBooks() {
    final selectedBoardName = _categories.isEmpty
        ? ''
        : _categories
        .firstWhere(
          (cat) => cat.id == selectedCategoryId,
      orElse: () => _categories.first,
    )
        .name;
    final selectedClassName = _classes.isEmpty
        ? ''
        : _classes
        .firstWhere(
          (c) => c.id == selectedClassId,
      orElse: () => _classes.first,
    )
        .name;

    return section(classes: 'dp-section', [
      div(classes: 'dp-container', [
        RSText('Discover Our Books',
            style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
        if (_categories.isNotEmpty)
          div(classes: 'dp-board-tabs', [
            for (final cat in _categories)
              button(
                type: ButtonType.button,
                classes:
                'dp-board-btn ${selectedCategoryId == cat.id ? 'active' : ''}',
                onClick: () => _onBoardChange(cat.id),
                [text(cat.name)],
              ),
          ]),
        if (_classes.isNotEmpty)
          div(classes: 'dp-class-bar', [
            for (final c in _classes)
              button(
                type: ButtonType.button,
                classes:
                'dp-class-pill ${selectedClassId == c.id ? 'active' : ''}',
                onClick: () => _onClassChange(c.id),
                [text(c.name)],
              ),
          ]),
        if (_isLoadingFilters || _isLoadingBooks)
          div(attributes: {'style': 'padding: 2rem 0; text-align: center;'}, [
            RSText('Loading books...',
                style: TStyle.f14_M.styleWith(color: RSColor.dpTextMuted)),
          ])
        else if (_books.isEmpty)
          div(attributes: {'style': 'padding: 2rem 0; text-align: center;'}, [
            RSText(
              selectedBoardName.isEmpty || selectedClassName.isEmpty
                  ? 'No books available right now.'
                  : 'No books available for $selectedBoardName - $selectedClassName yet.',
              style: TStyle.f14_M.styleWith(color: RSColor.dpTextMuted),
            ),
          ])
        else
          div(classes: 'dp-books-grid', [
            for (final book in _books)
              div(classes: 'dp-book-card', [
                div(classes: 'dp-book-img-wrap', [
                  img(
                    src: book.icon,
                    alt: book.name,
                    classes: 'dp-book-cover',
                    attributes: {'loading': 'lazy'},
                  ),
                  button(classes: 'dp-wish-btn', [
                    span(
                      classes: 'material-symbols-outlined',
                      attributes: {'style': 'font-size: 1.1rem;'},
                      [text('favorite_border')],
                    ),
                  ]),
                ]),
                div(classes: 'dp-book-meta', [
                  RSText(book.name,
                      style: TStyle.f12_B.styleWith(color: RSColor.dpTextDark)),
                  RSText(book.price,
                      style: TStyle.f12_B.styleWith(color: RSColor.error)),
                ]),
                div(classes: 'dp-book-rating-row', [
                  RSText(book.subjectName,
                      style: TStyle.f12_S.styleWith(color: RSColor.dpTextDark)),
                  button(classes: 'dp-btn-cart', [text('+ Add To Cart')]),
                ]),
                div(classes: 'dp-download-wrap', [
                  button(
                    type: ButtonType.button,
                    classes: 'dp-btn-download',
                    attributes: {
                      if (!book.hasDownloads) 'disabled': 'true',
                    },
                    onClick: book.hasDownloads
                        ? () => _toggleDownloadMenu(book.bookId)
                        : null,
                    [text(book.hasDownloads ? 'Download ▾' : 'No Downloads')],
                  ),
                  if (_openDownloadBookId == book.bookId && book.hasDownloads)
                    div(classes: 'dp-download-menu', [
                      if (book.ebook != null)
                        a(
                          href: book.ebook!,
                          classes: 'dp-download-item',
                          attributes: {
                            'target': '_blank',
                            'rel': 'noopener noreferrer',
                            'download': '',
                          },
                          [
                            span(classes: 'material-symbols-outlined',
                                [text('menu_book')]),
                            text('E-Book'),
                          ],
                        ),
                      if (book.answerKey != null)
                        a(
                          href: book.answerKey!,
                          classes: 'dp-download-item',
                          attributes: {
                            'target': '_blank',
                            'rel': 'noopener noreferrer',
                            'download': '',
                          },
                          [
                            span(classes: 'material-symbols-outlined',
                                [text('key')]),
                            text('Answer Key'),
                          ],
                        ),
                      if (book.activity != null)
                        a(
                          href: book.activity!,
                          classes: 'dp-download-item',
                          attributes: {
                            'target': '_blank',
                            'rel': 'noopener noreferrer',
                            'download': '',
                          },
                          [
                            span(classes: 'material-symbols-outlined',
                                [text('extension')]),
                            text('Activity'),
                          ],
                        ),
                      if (book.tg != null)
                        a(
                          href: book.tg!,
                          classes: 'dp-download-item',
                          attributes: {
                            'target': '_blank',
                            'rel': 'noopener noreferrer',
                            'download': '',
                          },
                          [
                            span(classes: 'material-symbols-outlined',
                                [text('school')]),
                            text('Teacher Guide'),
                          ],
                        ),
                    ]),
                ]),
              ]),
          ]),
      ]),
    ]);
  }

  // 3. BENEFITS OF BEING AN AUTHOR
  Component _buildAuthorBenefits() {
    const List<(String, String, String)> items = [
      ('stars', 'Highest Royalty Rates', 'Receive competitive royalty rates on your published work.'),
      ('monitoring', 'Live Royalty Track Dashboard', 'Track your earnings in real-time with our user-friendly dashboard.'),
      ('rocket_launch', 'Expeditious Publishing Process', 'Get your book published quickly with our streamlined process.'),
      ('public', 'Expanded Global Distribution', 'Reach readers worldwide with our extensive distribution network.'),
      ('storefront', 'Physical Store Distribution Support', 'Get support for distributing your book in physical stores.'),
      ('groups', 'Hand-Picked Publishing Team', 'Work with a dedicated team of publishing professionals.'),
      ('psychology', 'Acquire Complete Creative Control', 'Maintain full control over the creative aspects of your book.'),
      ('verified_user', 'Retain Rights to Your Book', 'Keep the rights to your book and make decisions on its use.'),
      ('movie', 'Cinematic Adaptations Support', 'Receive support for adapting your book into cinematic productions.'),
    ];

    return section(classes: 'dp-slate-section', [
      div(classes: 'dp-container', [
        div(classes: 'dp-center-head', [
          RSText('Benefits of Being an Author',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div(attributes: {'style': 'margin: 0.6rem 0;'}, [
            RSText(
              'Irrespective of whether you are a first-time publisher or an experienced author, here is why Deepu Prakashan Publishing is the perfect fit for you.',
              style: TStyle.f14_R.styleWith(color: RSColor.dpTextDark),
            ),
          ]),
          RSText('Certified By Government Of India',
              style: TStyle.f14_B.styleWith(color: RSColor.dpTextDark)),
        ]),
        div(classes: 'dp-benefits-grid', [
          for (final item in items)
            div(classes: 'dp-benefit-item', [
              span(
                  classes: 'material-symbols-outlined dp-benefit-icon',
                  [text(item.$1)]),
              div([
                RSText(item.$2,
                    style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
                div(attributes: {'style': 'margin-top: 0.25rem;'}, [
                  RSText(item.$3,
                      style: TStyle.f12_R.styleWith(color: RSColor.dpTextMuted)),
                ]),
              ]),
            ]),
        ]),
      ]),
    ]);
  }

  // 4. OUR LATEST BLOGS
  // 4. OUR LATEST BLOGS
  Component _buildLatestBlogs() {
    return section(classes: 'dp-section', [
      div(classes: 'dp-container', [
        div(attributes: {'style': 'text-align: center;'}, [
          RSText('Our Latest Blogs',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div(classes: 'dp-section-underline', []),
        ]),
        div(classes: 'dp-blogs-grid', [
          div(classes: 'dp-blog-card', [
            img(src: _blogImg1, alt: 'Workshop Blog', classes: 'dp-blog-img'),
            div(classes: 'dp-blog-body', [
              RSText('Workshop',
                  style: TStyle.f12_S.styleWith(color: RSColor.dpTextMuted)),
              RSText('ANNUAL GENERAL BODY MEETING A',
                  style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              RSText(
                'We attend the 46th Annual General Body Meeting and Conference of Principals held by the Associati...',
                style: TStyle.f12_R.styleWith(color: RSColor.dpTextMuted),
              ),
              div(classes: 'dp-blog-footer', [
                span([text('📅 September 19, 2024')]),
                span([text('•')]),
                span([text('💬 55')]),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  // 5. STATS BAR (4 COLUMNS)
  Component _buildStatsBar() {
    const List<(String, String, String)> stats = [
      ('groups', '2100+', 'Community members'),
      ('menu_book', '2000+', 'Books'),
      ('school', '9000+', 'Institute Reach'),
      ('workspace_premium', '33+', 'Years Experience'),
    ];
    return section(classes: 'dp-stats-strip', [
      div(classes: 'dp-container dp-stats-grid', [
        for (final s in stats)
          div(classes: 'dp-stat-box', [
            div(classes: 'dp-stat-top', [
              span(
                classes: 'material-symbols-outlined',
                attributes: {'style': 'font-size: 1.75rem; color: #024557;'},
                [text(s.$1)],
              ),
              RSText(s.$2, style: TStyle.f20_B.styleWith(color: RSColor.dpNavy)),
            ]),
            RSText(s.$3, style: TStyle.f14_M.styleWith(color: RSColor.dpTextDark)),
          ]),
      ]),
    ]);
  }

  // 6. OUR TEAM
  Component _buildOurTeam() {
    const List<(String, String)> team = [
      ('Manas Singh', 'Content Writer'),
      ('Alakh Rai', 'Team Lead'),
    ];
    return section(classes: 'dp-slate-section', [
      div(classes: 'dp-container', [
        div(classes: 'dp-center-head', [
          RSText('Our Team',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div(attributes: {'style': 'margin-top: 0.5rem;'}, [
            RSText(
              'We are a group of innovative, experienced, and proficient teams. You will love to collaborate with us.',
              style: TStyle.f14_R.styleWith(color: RSColor.dpTextMuted),
            ),
          ]),
          div(classes: 'dp-section-underline', []),
        ]),
        div(classes: 'dp-team-grid', [
          for (final member in team)
            div(classes: 'dp-team-card', [
              img(src: _teamAvatar, alt: member.$1, classes: 'dp-team-avatar'),
              RSText(member.$1,
                  style: TStyle.f16_B.styleWith(color: RSColor.dpTextDark)),
              div(attributes: {'style': 'margin-top: 0.2rem;'}, [
                RSText(member.$2,
                    style: TStyle.f12_R.styleWith(color: RSColor.dpTextMuted)),
              ]),
            ]),
        ]),
      ]),
    ]);
  }

  // 7. WANT MORE INFO? CONTACT US
  Component _buildContactSection() {
    return section(classes: 'dp-section', [
      div(classes: 'dp-container dp-contact-grid', [
        div([
          RSText('Want more info?',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div([
            RSText('Contact us',
                style: TStyle.f20_S.styleWith(color: RSColor.dpTextDark))
          ]),
          img(src: _contactPhoneImg, alt: 'Contact Us', classes: 'dp-contact-img'),
          RSText(
            'At Deepu Prakashan, we are helping students with their study journey.',
            style: TStyle.f14_R.styleWith(color: RSColor.dpTextMuted),
          ),
        ]),
        form(
          classes: 'dp-form-card',
          attributes: {'novalidate': 'true'},
          events: {'submit': _handleContactSubmit},
          [
            div([
              input(
                type: InputType.text,
                classes: 'dp-input',
                value: _contactName,
                onInput: (val) => setState(() {
                  _contactName = val.toString();
                  if (_nameError != null) _nameError = null;
                }),
                attributes: {
                  'placeholder': 'Name',
                  if (_nameError != null)
                    'style': 'border-color: #dc2626;',
                },
              ),
              if (_nameError != null)
                div(
                  attributes: {
                    'style':
                    'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
                  },
                  [text(_nameError!)],
                ),
            ]),
            div([
              input(
                type: InputType.tel,
                classes: 'dp-input',
                value: _contactPhone,
                onInput: (val) {
                  final digitsOnly =
                  val.toString().replaceAll(RegExp(r'[^0-9]'), '');
                  final clipped = digitsOnly.length > 10
                      ? digitsOnly.substring(0, 10)
                      : digitsOnly;
                  setState(() {
                    _contactPhone = clipped;
                    if (_phoneError != null) _phoneError = null;
                  });
                },
                attributes: {
                  'placeholder': 'Phone Number',
                  'maxlength': '10',
                  'inputmode': 'numeric',
                  if (_phoneError != null)
                    'style': 'border-color: #dc2626;',
                },
              ),
              if (_phoneError != null)
                div(
                  attributes: {
                    'style':
                    'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
                  },
                  [text(_phoneError!)],
                ),
            ]),
            div([
              input(
                type: InputType.email,
                classes: 'dp-input',
                value: _contactEmail,
                onInput: (val) => setState(() {
                  _contactEmail = val.toString();
                  if (_emailError != null) _emailError = null;
                }),
                attributes: {
                  'placeholder': 'Email',
                  if (_emailError != null)
                    'style': 'border-color: #dc2626;',
                },
              ),
              if (_emailError != null)
                div(
                  attributes: {
                    'style':
                    'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
                  },
                  [text(_emailError!)],
                ),
            ]),
            div([
              textarea(
                key: ValueKey('msg_$_formResetKey'),
                classes: 'dp-textarea',
                onInput: (val) => setState(() {
                  _contactMessage = val.toString();
                  if (_messageError != null) _messageError = null;
                }),
                attributes: {
                  'rows': '4',
                  'placeholder': 'Message',
                  if (_messageError != null)
                    'style': 'border-color: #dc2626;',
                },
                [text(_contactMessage)],
              ),
              if (_messageError != null)
                div(
                  attributes: {
                    'style':
                    'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
                  },
                  [text(_messageError!)],
                ),
            ]),
            if (_contactFeedback != null)
              div(
                attributes: {
                  'style':
                  'padding: 0.65rem 0.85rem; border-radius: 0.4rem; font-size: 0.85rem; font-weight: 600; background: ${_contactSuccess ? '#dcfce7' : '#fee2e2'}; color: ${_contactSuccess ? '#15803d' : '#dc2626'};',
                },
                [text(_contactFeedback!)],
              ),
            button(
              type: ButtonType.button,
              classes: 'dp-btn-submit',
              onClick: () => _handleContactSubmit(null),
              attributes: {
                if (_isSubmittingContact) 'disabled': 'true',
              },
              [text(_isSubmittingContact ? 'Submitting...' : 'Submit')],
            ),
          ],
        ),
      ]),
    ]);
  }

  // 8. EXPLORE OUR CATALOGUE
  // Component _buildExploreCatalogue() {
  //   return section(classes: 'dp-slate-section', [
  //     div(classes: 'dp-container dp-catalogue-grid', [
  //       div([
  //         RSText('Explore Our Catalogue',
  //             style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
  //         div(attributes: {'style': 'margin-top: 0.6rem;'}, [
  //           RSText(
  //             'Discover our range of books and study materials tailored to enhance your learning experience.',
  //             style: TStyle.f14_R.styleWith(color: RSColor.dpTextDark),
  //           ),
  //         ]),
  //         a(href: AppRoutes.catalogues, classes: 'dp-btn-browse', [
  //           text('Browse Catalogue')
  //         ]),
  //       ]),
  //       div(classes: 'dp-catalogue-card', [
  //         span(
  //           classes: 'material-symbols-outlined',
  //           attributes: {'style': 'font-size: 7rem; color: #024557;'},
  //           [text('menu_book')],
  //         ),
  //       ]),
  //     ]),
  //   ]);
  // }

  // 9. OUR GALLERY

  // 8. EXPLORE OUR CATALOGUE
  Component _buildExploreCatalogue() {
    return section(classes: 'dp-slate-section', [
      div(classes: 'dp-container dp-catalogue-grid', [
        div([
          RSText('Explore Our Catalogue',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div(attributes: {'style': 'margin-top: 0.6rem;'}, [
            RSText(
              'Discover our range of books and study materials tailored to enhance your learning experience.',
              style: TStyle.f14_R.styleWith(color: RSColor.dpTextDark),
            ),
          ]),
          a(
            href: 'https://apis.deepuprakashan.com/static/catalog/Catalogue.pdf',
            classes: 'dp-btn-browse',
            attributes: {
              'target': '_blank',
              'rel': 'noopener noreferrer',
            },
            [text('Browse Catalogue')],
          ),
        ]),
        div(classes: 'dp-catalogue-card', [
          img(
            src: '/images/notebook.gif',
            alt: 'Explore Catalogue',
            classes: 'dp-catalogue-gif',
          ),
        ]),
      ]),
    ]);
  }

  Component _buildGallery() {
    const List<(String, String)> pics = [
      (_galleryImg1, 'Our Noida Office Entry Cabin'),
      (_galleryImg2, 'Office Hall'),
      (_galleryImg3, '10 th Foundation Day'),
    ];
    return section(classes: 'dp-section', [
      div(classes: 'dp-container', [
        div(attributes: {'style': 'text-align: center;'}, [
          RSText('Our Gallery',
              style: TStyle.f24_B.styleWith(color: RSColor.dpTextDark)),
          div(classes: 'dp-section-underline', []),
        ]),
        div(classes: 'dp-gallery-grid', [
          for (final p in pics)
            div(classes: 'dp-gallery-card', [
              div(classes: 'dp-gallery-img-wrap', [
                img(src: p.$1, alt: p.$2, classes: 'dp-gallery-img'),
              ]),
              div(classes: 'dp-gallery-caption', [
                RSText(p.$2,
                    style: TStyle.f14_M.styleWith(color: RSColor.dpTextMuted)),
              ]),
            ]),
        ]),
      ]),
    ]);
  }
}