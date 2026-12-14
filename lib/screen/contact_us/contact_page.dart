
import 'package:jaspr/dom.dart' hide Color;
import 'package:jaspr/jaspr.dart';

import '../../constants/rs_color.dart';
import '../../routes/app_routes.dart';
import '../../services/Api_Service.dart';
import '../../widgets/dp_footer.dart';
import '../../widgets/dp_navbar.dart';
import '../../widgets/style/rs_style.dart';
import '../../widgets/style/rs_t_i_b.dart';

@client
class ContactPage extends StatefulComponent {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  static const String _email = 'info@deepuprakashan.com';
  static const String _emailHref = 'mailto:info@deepuprakashan.com';
  static const String _phoneHref = 'tel:01204121656';

  static const String _regOfficeMapEmbed =
      'https://maps.google.com/maps?q=4675/21,+Ansari+Road,+Darya+Ganj,+New+Delhi+110002&t=&z=16&ie=UTF8&iwloc=&output=embed';
  static const String _regOfficeMapLink =
      'https://www.google.com/maps/search/?api=1&query=4675/21+Ansari+Road+Darya+Ganj+New+Delhi+110002';

  static const String _corpOfficeMapEmbed =
      'https://maps.google.com/maps?q=H-83,+Sector+63,+Noida,+Uttar+Pradesh+201301&t=&z=16&ie=UTF8&iwloc=&output=embed';
  static const String _corpOfficeMapLink =
      'https://www.google.com/maps/search/?api=1&query=H-83+Sector+63+Noida+Uttar+Pradesh+201301';

  // Form States
  String name = '';
  String phone = '';
  String email = '';
  String message = '';

  String? _nameError;
  String? _phoneError;
  String? _emailError;
  String? _messageError;

  bool _isSubmitting = false;
  String? formMessage;
  bool isError = false;
  int _formResetKey = 0;

  bool _validateForm() {
    final trimmedName = name.trim();
    final trimmedPhone = phone.trim();
    final trimmedEmail = email.trim();
    final trimmedMessage = message.trim();

    String? nameErr;
    String? phoneErr;
    String? emailErr;
    String? msgErr;

    if (trimmedName.isEmpty) {
      nameErr = 'Name is required.';
    } else if (trimmedName.length < 2) {
      nameErr = 'Please enter at least 2 characters.';
    }

    if (trimmedPhone.isEmpty) {
      phoneErr = 'Phone number is required.';
    } else if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(trimmedPhone)) {
      phoneErr = 'Enter a valid 10-digit Indian mobile number.';
    }

    if (trimmedEmail.isEmpty) {
      emailErr = 'Email address is required.';
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(trimmedEmail)) {
      emailErr = 'Enter a valid email address.';
    }

    if (trimmedMessage.isEmpty) {
      msgErr = 'Message is required.';
    } else if (trimmedMessage.length < 5) {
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

  Future<void> _handleSubmit(dynamic event) async {
    event?.preventDefault();
    if (_isSubmitting) return;

    setState(() => formMessage = null);

    if (!_validateForm()) return;

    setState(() => _isSubmitting = true);

    final apiMessage = await ApiService.saveContact(
      name: name.trim(),
      phone: phone.trim(),
      email: email.trim(),
      message: message.trim(),
    );

    if (mounted) {
      setState(() {
        _isSubmitting = false;
        if (apiMessage != null && apiMessage.isNotEmpty) {
          isError = false;
          formMessage = apiMessage;
          name = '';
          phone = '';
          email = '';
          message = '';
          _nameError = null;
          _phoneError = null;
          _emailError = null;
          _messageError = null;
          _formResetKey++;
        } else {
          isError = true;
          formMessage = 'Unable to submit enquiry. Please try again.';
        }
      });
    }
  }

  @override
  Component build(BuildContext context) {
    return div(classes: 'dp-page-wrap', [
      const DpNavbar(activeRoute: AppRoutes.contact),
      _buildContactHeroForm(),
      _buildRegisteredOffice(),
      _buildCorporateOffice(),
      const DpFooter(),
    ]);
  }

  // 1. HERO HEADING + WORKING CONTACT FORM
  // Component _buildContactHeroForm() {
  //   return section(classes: 'dp-contact-hero', [
  //     div(classes: 'dp-container dp-contact-hero-grid', [
  //       div(classes: 'dp-contact-headline', [
  //         h1(classes: 'dp-contact-headline-text', [
  //           text('We are always here to help you. Get in touch with us'),
  //         ]),
  //       ]),
  //       form(
  //         classes: 'dp-contact-form-box',
  //         attributes: {'novalidate': 'true'},
  //         events: {'submit': _handleSubmit},
  //         [
  //           if (formMessage != null)
  //             div(
  //               classes: 'dp-form-alert ${isError ? 'error' : 'success'}',
  //               [text(formMessage!)],
  //             ),
  //           div([
  //             input(
  //               type: InputType.text,
  //               classes: 'dp-input',
  //               value: name,
  //               onInput: (val) => setState(() {
  //                 name = val.toString();
  //                 if (_nameError != null) _nameError = null;
  //               }),
  //               attributes: {
  //                 'placeholder': 'Name',
  //                 if (_nameError != null) 'style': 'border-color: #dc2626;',
  //               },
  //             ),
  //             if (_nameError != null)
  //               div(
  //                 attributes: {
  //                   'style':
  //                   'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
  //                 },
  //                 [text(_nameError!)],
  //               ),
  //           ]),
  //           div([
  //             input(
  //               type: InputType.tel,
  //               classes: 'dp-input',
  //               value: phone,
  //               onInput: (val) {
  //                 final digitsOnly =
  //                 val.toString().replaceAll(RegExp(r'[^0-9]'), '');
  //                 final clipped = digitsOnly.length > 10
  //                     ? digitsOnly.substring(0, 10)
  //                     : digitsOnly;
  //                 setState(() {
  //                   phone = clipped;
  //                   if (_phoneError != null) _phoneError = null;
  //                 });
  //               },
  //               attributes: {
  //                 'placeholder': 'Phone Number',
  //                 'maxlength': '10',
  //                 'inputmode': 'numeric',
  //                 if (_phoneError != null) 'style': 'border-color: #dc2626;',
  //               },
  //             ),
  //             if (_phoneError != null)
  //               div(
  //                 attributes: {
  //                   'style':
  //                   'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
  //                 },
  //                 [text(_phoneError!)],
  //               ),
  //           ]),
  //           div([
  //             input(
  //               type: InputType.email,
  //               classes: 'dp-input',
  //               value: email,
  //               onInput: (val) => setState(() {
  //                 email = val.toString();
  //                 if (_emailError != null) _emailError = null;
  //               }),
  //               attributes: {
  //                 'placeholder': 'Email',
  //                 if (_emailError != null) 'style': 'border-color: #dc2626;',
  //               },
  //             ),
  //             if (_emailError != null)
  //               div(
  //                 attributes: {
  //                   'style':
  //                   'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
  //                 },
  //                 [text(_emailError!)],
  //               ),
  //           ]),
  //           div([
  //             textarea(
  //               key: ValueKey('contact_msg_$_formResetKey'),
  //               classes: 'dp-textarea',
  //               onInput: (val) => setState(() {
  //                 message = val.toString();
  //                 if (_messageError != null) _messageError = null;
  //               }),
  //               attributes: {
  //                 'rows': '5',
  //                 'placeholder': 'Message',
  //                 if (_messageError != null)
  //                   'style': 'border-color: #dc2626;',
  //               },
  //               [text(message)],
  //             ),
  //             if (_messageError != null)
  //               div(
  //                 attributes: {
  //                   'style':
  //                   'color: #dc2626; font-size: 0.78rem; margin-top: 0.25rem;',
  //                 },
  //                 [text(_messageError!)],
  //               ),
  //           ]),
  //           button(
  //             type: ButtonType.button,
  //             classes: 'dp-btn-submit',
  //             onClick: () => _handleSubmit(null),
  //             attributes: {
  //               if (_isSubmitting) 'disabled': 'true',
  //             },
  //             [text(_isSubmitting ? 'Submitting...' : 'Submit')],
  //           ),
  //         ],
  //       ),
  //     ]),
  //   ]);
  // }

  // 2. REGISTERED OFFICE + LIVE GOOGLE MAP


  Component _buildContactHeroForm() {
    return section(classes: 'dp-contact-hero', [
      iframe(
        src:
        'https://maps.google.com/maps?q=28.5950,77.2950&t=m&z=12&ie=UTF8&iwloc=&output=embed',
        classes: 'dp-contact-bg-map',
        attributes: {
          'loading': 'lazy',
          'tabindex': '-1',
          'aria-hidden': 'true',
          'title': 'New Delhi to Noida Map Background',
        },
        [],
      ),
      div(classes: 'dp-container dp-contact-hero-grid', [
        div(classes: 'dp-contact-headline', [
          h1(classes: 'dp-contact-headline-text', [
            text('We are always here to help you. Get in touch with us'),
          ]),
        ]),
        form(
          classes: 'dp-contact-form-box',
          attributes: {'novalidate': 'true'},
          events: {'submit': _handleSubmit},
          [
            if (formMessage != null)
              div(
                classes: 'dp-form-alert ${isError ? 'error' : 'success'}',
                [text(formMessage!)],
              ),
            div([
              input(
                type: InputType.text,
                classes: 'dp-input',
                value: name,
                onInput: (val) => setState(() {
                  name = val.toString();
                  if (_nameError != null) _nameError = null;
                }),
                attributes: {
                  'placeholder': 'Name',
                  if (_nameError != null) 'style': 'border-color: #dc2626;',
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
                value: phone,
                onInput: (val) {
                  final digitsOnly =
                  val.toString().replaceAll(RegExp(r'[^0-9]'), '');
                  final clipped = digitsOnly.length > 10
                      ? digitsOnly.substring(0, 10)
                      : digitsOnly;
                  setState(() {
                    phone = clipped;
                    if (_phoneError != null) _phoneError = null;
                  });
                },
                attributes: {
                  'placeholder': 'Phone Number',
                  'maxlength': '10',
                  'inputmode': 'numeric',
                  if (_phoneError != null) 'style': 'border-color: #dc2626;',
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
                value: email,
                onInput: (val) => setState(() {
                  email = val.toString();
                  if (_emailError != null) _emailError = null;
                }),
                attributes: {
                  'placeholder': 'Email',
                  if (_emailError != null) 'style': 'border-color: #dc2626;',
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
                key: ValueKey('contact_msg_$_formResetKey'),
                classes: 'dp-textarea',
                onInput: (val) => setState(() {
                  message = val.toString();
                  if (_messageError != null) _messageError = null;
                }),
                attributes: {
                  'rows': '5',
                  'placeholder': 'Message',
                  if (_messageError != null)
                    'style': 'border-color: #dc2626;',
                },
                [text(message)],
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
            button(
              type: ButtonType.button,
              classes: 'dp-btn-submit',
              onClick: () => _handleSubmit(null),
              attributes: {
                if (_isSubmitting) 'disabled': 'true',
              },
              [text(_isSubmitting ? 'Submitting...' : 'Submit')],
            ),
          ],
        ),
      ]),
    ]);
  }
  Component _buildRegisteredOffice() {
    return section(classes: 'dp-office-section', [
      div(classes: 'dp-container dp-office-grid', [
        div(classes: 'dp-map-wrapper', [
          iframe(
            src: _regOfficeMapEmbed,
            classes: 'dp-map-iframe',
            attributes: {
              'loading': 'lazy',
              'referrerpolicy': 'no-referrer-when-downgrade',
              'allowfullscreen': 'true',
              'title': 'Deepu Prakashan Registered Office Map',
            },
            [],
          ),
        ]),
        div(classes: 'dp-office-info', [
          RSText('Registered Office',
              style: TStyle.f28_B.styleWith(color: RSColor.dpTextDark)),
          RSText(
            '4675/21, Ansari Road, Darya Ganj, New Delhi-110002',
            style: TStyle.f14_R.styleWith(color: RSColor.dpTextMuted),
          ),
          a(href: _emailHref, classes: 'dp-office-link', [
            RSText(_email, style: TStyle.f14_M.styleWith(color: RSColor.dpNavy)),
          ]),
          div([
            a(
              href: _regOfficeMapLink,
              classes: 'dp-open-map-btn',
              attributes: {'target': '_blank', 'rel': 'noopener noreferrer'},
              [
                span(
                  classes: 'material-symbols-outlined',
                  attributes: {'style': 'font-size: 1.05rem;'},
                  [text('location_on')],
                ),
                text('Open in Maps'),
              ],
            ),
          ]),
        ]),
      ]),
    ]);
  }

  // 3. CORPORATE & SALES OFFICE + LIVE GOOGLE MAP
  Component _buildCorporateOffice() {
    return section(classes: 'dp-office-section alt-bg', [
      div(classes: 'dp-container dp-office-grid reverse', [
        div(classes: 'dp-office-info', [
          RSText('Corporate & Sales Office',
              style: TStyle.f28_B.styleWith(color: RSColor.dpTextDark)),
          RSText(
            'H-83, Sector-63, Noida-201301 (U.P.)',
            style: TStyle.f14_R.styleWith(color: RSColor.dpTextMuted),
          ),
          a(href: _phoneHref, classes: 'dp-office-link', [
            RSText('0120-4121656, 4129019, 4129020',
                style: TStyle.f14_M.styleWith(color: RSColor.dpNavy)),
          ]),
          a(href: _emailHref, classes: 'dp-office-link', [
            RSText(_email, style: TStyle.f14_M.styleWith(color: RSColor.dpNavy)),
          ]),
          RSText(
            'Monday – Saturday 6:30am to 8:30pm',
            style: TStyle.f14_S.styleWith(color: RSColor.dpTextDark),
          ),
          div([
            a(
              href: _corpOfficeMapLink,
              classes: 'dp-open-map-btn',
              attributes: {'target': '_blank', 'rel': 'noopener noreferrer'},
              [
                span(
                  classes: 'material-symbols-outlined',
                  attributes: {'style': 'font-size: 1.05rem;'},
                  [text('location_on')],
                ),
                text('Open in Maps'),
              ],
            ),
          ]),
        ]),
        div(classes: 'dp-map-wrapper', [
          iframe(
            src: _corpOfficeMapEmbed,
            classes: 'dp-map-iframe',
            attributes: {
              'loading': 'lazy',
              'referrerpolicy': 'no-referrer-when-downgrade',
              'allowfullscreen': 'true',
              'title': 'Deepu Prakashan Corporate & Sales Office Map',
            },
            [],
          ),
        ]),
      ]),
    ]);
  }
}