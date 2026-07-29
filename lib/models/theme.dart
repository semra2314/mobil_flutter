class AppTheme {
  final String id;
  final String name;
  final String previewImageUrl;
  final bool isPremium;
  final ThemeColors colors;
  final String fontFamily;
  final String layoutStyle;

  AppTheme({
    required this.id,
    required this.name,
    required this.previewImageUrl,
    required this.isPremium,
    required this.colors,
    required this.fontFamily,
    required this.layoutStyle,
  });

  factory AppTheme.fromJson(Map<String, dynamic> json) {
    return AppTheme(
      id: json['id'] as String,
      name: json['name'] as String,
      previewImageUrl: json['preview_image_url'] as String,
      isPremium: json['is_premium'] as bool,
      colors: ThemeColors.fromJson(json['colors'] as Map<String, dynamic>),
      fontFamily: json['font_family'] as String,
      layoutStyle: json['layout_style'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'preview_image_url': previewImageUrl,
      'is_premium': isPremium,
      'colors': colors.toJson(),
      'font_family': fontFamily,
      'layout_style': layoutStyle,
    };
  }
}

class ThemeColors {
  final String background;
  final String text;
  final String accent;

  ThemeColors({
    required this.background,
    required this.text,
    required this.accent,
  });

  factory ThemeColors.fromJson(Map<String, dynamic> json) {
    return ThemeColors(
      background: json['background'] as String,
      text: json['text'] as String,
      accent: json['accent'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'background': background,
      'text': text,
      'accent': accent,
    };
  }
}