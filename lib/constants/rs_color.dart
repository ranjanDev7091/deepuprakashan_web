import 'dart:math';

class Color {
  final int value;

  const Color(this.value);

  int get alpha => (0xff000000 & value) >> 24;
  int get red => (0x00ff0000 & value) >> 16;
  int get green => (0x0000ff00 & value) >> 8;
  int get blue => (0x000000ff & value) >> 0;

  double get opacity => alpha / 255.0;

  String toHex() {
    return '#${(value & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  String toRgba([double? overrideOpacity]) {
    final op = overrideOpacity ?? opacity;
    return 'rgba($red, $green, $blue, ${op.toStringAsFixed(2)})';
  }

  @override
  String toString() => toHex();

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Color && other.value == value);

  @override
  int get hashCode => value.hashCode;
}

class MaterialColor extends Color {
  final Map<int, Color> _swatch;

  const MaterialColor(super.value, this._swatch);

  Color? operator [](int index) => _swatch[index];
}

class LinearGradient {
  final List<Color> colors;
  final String direction;

  const LinearGradient({
    required this.colors,
    this.direction = 'to bottom',
  });

  String toCss() {
    final colorStrs = colors.map((c) => c.toHex()).join(', ');
    return 'linear-gradient($direction, $colorStrs)';
  }

  @override
  String toString() => toCss();
}

class RSColor {
  static const MaterialColor materialPrimaryColor = MaterialColor(
    0xff0B1E33, // Deepu Prakashan Navy Primary
    <int, Color>{
      50: Color(0xFFE3EAF2),
      100: Color(0xFFB9CBD9),
      200: Color(0xFF8BA8BF),
      300: Color(0xFF5D85A5),
      400: Color(0xFF3A6B91),
      500: Color(0xFF17517E),
      600: Color(0xFF12466F),
      700: Color(0xFF0E395D),
      800: Color(0xFF0B2C4A),
      900: Color(0xFF0B1E33),
    },
  );

  static final List<Color> _primaries = [
    const Color(0xFFF44336),
    const Color(0xFFE91E63),
    const Color(0xFF9C27B0),
    const Color(0xFF673AB7),
    const Color(0xFF3F51B5),
    const Color(0xFF2196F3),
    const Color(0xFF03A9F4),
    const Color(0xFF00BCD4),
    const Color(0xFF009688),
    const Color(0xFF4CAF50),
    const Color(0xFF8BC34A),
    const Color(0xFFCDDC39),
    const Color(0xFFFFEB3B),
    const Color(0xFFFFC107),
    const Color(0xFFFF9800),
    const Color(0xFFFF5722),
    const Color(0xFF795548),
    const Color(0xFF607D8B),
  ];

  MaterialColor get randomColor =>
      MaterialColor(_primaries[Random().nextInt(_primaries.length)].value, const {});

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [dpNavy, dpNavyBtn],
    direction: 'to bottom',
  );

  // ==========================================
  // DEEPU PRAKASHAN BRAND COLORS (FROM VIDEO)
  // ==========================================
  static const Color dpNavy = Color(0xFF024557);        // Exact TopBar, Nav Pill, Footer
  static const Color dpNavyBtn = Color(0xFF024557);     // Add to Cart, Submit Btn
  static const Color dpNavyHover = Color(0xFF013340);   // Button Hover
  static const Color dpYellow = Color(0xFFF5B700);      // Active Board Tab, Highlights
  static const Color dpBlue = Color(0xFF1D8FE1);        // Browse Catalogue, Stats, Links
  static const Color dpSlateBg = Color(0xFFDCE6EE);     // Author Banner & Catalogue BG
  static const Color dpLightBg = Color(0xFFF8FAFC);     // Blogs Section BG
  static const Color dpGreyBtn = Color(0xFF6C757D);     // Download Dropdown Btn
  static const Color dpTextDark = Color(0xFF1E293B);    // Main Headings & Book Titles
  static const Color dpTextMuted = Color(0xFF64748B);   // Descriptions & Subtitles
  static const Color dpBorder = Color(0xFFE2E8F0);      // Cards & Input Borders
  static const Color dpFooterText = Color(0xFFCBD5E1);  // Footer Links & Text

  // ==========================================
  // EXISTING COMMON COLORS (PRESERVED)
  // ==========================================
  static const Color transparent = Color(0x00000000);
  static const Color cboPrimaryDark = Color(0xff00386a);
  static const Color cboPrimaryLight = Color(0xFF26A69A);
  static const Color cboPrimary = Color(0xFF049B8D);
  static const Color primary = Color(0xFF068B7B);
  static const Color primarySoft = Color(0xFF006C60);
  static const Color primaryExtraSoft = Color(0xFFEFF3FC);
  static const Color secondarySoft = Color(0xFF9D9D9D);
  static const Color secondaryExtraSoft = Color(0xFFE9E9E9);
  static const Color error = Color(0xFFD00E0E);
  static const Color success = Color(0xFF16AE26);
  static const Color warning = Color(0xFFEB8600);
  static const Color white = Color(0xFFFFFFFF);
  static const Color fontColor = Color(0xFF003D67);
  static const Color cbtGrey = Color(0xFFABA8A8);
  static const Color cbtPrimarColor = Color(0xFF00796B);

  static const Color borderSideColor = Color(0x42000000);
  static Color get borderSideFocusedColor => dpNavyBtn;
  static MaterialColor get primaryColor => materialPrimaryColor;

  static Color? colorFromHex(String? hex) {
    if (hex?.isNotEmpty ?? false) {
      final clean = hex!.replaceAll('#', '').trim();
      return Color(int.parse(clean.length == 6 ? clean : clean.substring(0, 6), radix: 16) + 0xFF000000);
    }
    return null;
  }
}