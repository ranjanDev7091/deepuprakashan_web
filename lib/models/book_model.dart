
import '../constants/rs_u.dart';

class BookModel {
  final int bookId;
  final String name;
  final String price;
  final String icon;
  final String subjectName;
  final String? answerKey;
  final String? ebook;
  final String? activity;
  final String? tg;

  const BookModel({
    required this.bookId,
    required this.name,
    required this.price,
    required this.icon,
    required this.subjectName,
    this.answerKey,
    this.ebook,
    this.activity,
    this.tg,
  });

  factory BookModel.fromJson(
      Map<String, dynamic> json, {
        String Function(String?)? resolveMedia,
      }) {
    String formatUrl(dynamic val) {
      final raw = (val ?? '').toString().trim();
      if (raw.isEmpty || raw.toLowerCase() == 'none') return '';
      if (resolveMedia != null) return resolveMedia(raw);
      if (raw.startsWith('http://') || raw.startsWith('https://')) {
        return raw;
      }
      final cleanPath = raw.startsWith('/') ? raw.substring(1) : raw;
      return '${ApiConstants.mediaBaseUrl}/$cleanPath';
    }

    String? formatNullableUrl(dynamic val) {
      final formatted = formatUrl(val);
      return formatted.isEmpty ? null : formatted;
    }

    final rawPrice = (json['PR_PRICE'] ?? '').toString().trim();
    final formattedPrice =
    (rawPrice.isEmpty || rawPrice.toLowerCase() == 'none' || rawPrice == '0.00')
        ? 'On Request'
        : '₹$rawPrice';

    return BookModel(
      bookId: (json['BOOK_ID'] as num?)?.toInt() ?? 0,
      name: (json['PR_NAME'] ?? '').toString().trim(),
      price: formattedPrice,
      icon: formatUrl(json['PR_ICON']),
      subjectName: (json['PR_SUBJECT_NAME'] ?? '').toString().trim(),
      answerKey: formatNullableUrl(json['PR_ANSWER_KEY']),
      ebook: formatNullableUrl(json['PR_EBOOK']),
      activity: formatNullableUrl(json['PR_ACTIVITY']),
      tg: formatNullableUrl(json['PR_TG']),
    );
  }

  bool get hasDownloads =>
      answerKey != null || ebook != null || activity != null || tg != null;
}