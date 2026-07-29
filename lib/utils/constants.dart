class AppConstants {
  // App Info
  static const String appName = 'Ataların Sözü';
  static const String appVersion = '1.0.0';
  
  // Firebase Collection Names
  static const String proverbsCollection = 'proverbs';
  static const String themesCollection = 'themes';
  static const String usersCollection = 'users';
  static const String dailyProverbCollection = 'daily_proverb';
  
  // Storage Keys
  static const String selectedThemeKey = 'selected_theme';
  static const String themeModeKey = 'theme_mode';
  static const String favoritesKey = 'favorites';
  static const String notificationTimeKey = 'notification_time';
  
  // IAP Product IDs
  static const String premiumUnlockProduct = 'premium_unlock';
  static const String adRemoveProduct = 'ad_remove';
  
  // Widget Refresh Time
  static const String widgetRefreshTime = '09:00';
  
  // Default Values
  static const int defaultDailyProverbId = 1;
  static const String defaultThemeId = 'minimalist_white';
}

class AppStrings {
  // General
  static const String loading = 'Yükleniyor...';
  static const String error = 'Bir hata oluştu';
  static const String retry = 'Tekrar dene';
  static const String cancel = 'İptal';
  static const String confirm = 'Onayla';
  static const String save = 'Kaydet';
  static const String delete = 'Sil';
  static const String edit = 'Düzenle';
  static const String share = 'Paylaş';
  static const String copy = 'Kopyala';
  
  // Auth
  static const String signIn = 'Giriş Yap';
  static const String signOut = 'Çıkış Yap';
  static const String signUp = 'Kayıt Ol';
  static const String forgotPassword = 'Şifremi Unuttum';
  
  // Proverbs
  static const String proverb = 'Atasözü';
  static const String idiom = 'Deyim';
  static const String meaning = 'Anlamı';
  static const String example = 'Örnek Cümle';
  static const String tags = 'Etiketler';
  
  // Themes
  static const String theme = 'Tema';
  static const String selectTheme = 'Temayı Seç';
  static const String premium = 'Premium';
  static const String free = 'Ücretsiz';
  
  // Widget
  static const String widget = 'Widget';
  static const String addWidget = 'Widget Ekle';
  static const String widgetGuide = 'Widget Nasıl Eklenir?';
  
  // Favorites
  static const String favorites = 'Favoriler';
  static const String addToFavorites = 'Favorilere Ekle';
  static const String removeFromFavorites = 'Favorilerden Çıkar';
  
  // Search
  static const String search = 'Ara';
  static const String searchPlaceholder = 'Atasözü veya deyim arayın';
  static const String noResults = 'Sonuç bulunamadı';
  
  // Premium
  static const String unlockPremium = 'Premium Aç';
  static const String premiumFeatures = 'Premium Özellikler';
  static const String allThemes = 'Tüm Temalar';
  static const String noAds = 'Reklamsız Deneyim';
}