# Firebase Kurulum Rehberi

## Adım 1: Firebase Projesi Oluşturma

1. [Firebase Console](https://console.firebase.google.com/) adresine gidin
2. Google hesabınızla giriş yapın
3. "Add project" butonuna tıklayın
4. Proje adı: `widget-marketplace-atalarinsozu`
5. "Continue" butonuna tıklayın
6. Google Analytics etkinleştirin (önerilir)
7. Proje oluşturulmasını bekleyin

## Adım 2: Firestore Database Kurulumu

1. Firebase Console'da "Build" menüsünden "Firestore Database" seçeneğine tıklayın
2. "Create database" butonuna tıklayın
3. Konum seçin: `eur3 (europe-west)` veya Türkiye'ye en yakın bölge
4. "Start in test mode" seçeneğini seçin (30 gün sonra güvenlik kuralları güncellenecek)
5. "Enable" butonuna tıklayın

## Adım 3: Authentication Kurulumu

1. "Build" menüsünden "Authentication" seçeneğine tıklayın
2. "Get started" butonuna tıklayın
3. Aşağıdaki sağlayıcıları etkinleştirin:
   - **Email/Password**: "Enable" butonuna tıklayın
   - **Google**: "Enable" butonuna tıklayın, OAuth consent screen'i doldurun
   - **Apple**: (iOS için) "Enable" butonuna tıklayın

## Adım 4: Remote Config Kurulumu

1. "Build" menüsünden "Remote Config" seçeneğine tıklayın
2. "Create configuration" butonuna tıklayın
3. Aşağıdaki parametreleri ekleyin:
   - `daily_proverb_refresh_time`: `09:00` (String)
   - `max_favorites_count`: `100` (Number)
   - `premium_price`: `49.99` (String)
4. "Publish" butonuna tıklayın

## Adım 5: Analytics Kurulumu

1. "Build" menüsünden "Analytics" seçeneğine tıklayın
2. Zaten proje oluştururken etkinleştirdiyseniz hazır olacaktır
3. Etkinleştirmediyseniz "Enable" butonuna tıklayın

## Adım 6: Crashlytics Kurulumu

1. "Build" menüsünden "Crashlytics" seçeneğine tıklayın
2. "Get started" butonuna tıklayın
3. "Next" butonuna tıklayın
4. Firebase Terms of Service'i kabul edin

## Adım 7: Cloud Functions Kurulumu (Opsiyonel)

1. Firebase Console'da "Functions" seçeneğine tıklayın
2. "Get started" butonuna tıklayın
3. Firebase projenizi seçin
4. "Next" butonuna tıklayın
5. Functions will be created in your project: Accept

## Adım 8: Android Uygulaması Ekleme

1. Firebase Console'da proje ayarları (gear icon) tıklayın
2. "Project settings" seçeneğine tıklayın
3. "Your apps" bölümünde "Add app" butonuna tıklayın
4. Android ikonunu seçin
5. Paket adı: `com.widgetmarketplace.atalarinsozu`
6. "Register app" butonuna tıklayın
7. `google-services.json` dosyasını indirin
8. Bu dosyayı projenizde `android/app/` klasörüne koyun
9. Firebase kurulum adımlarını tamamlayın

## Adım 9: iOS Uygulaması Ekleme

1. "Your apps" bölümünde tekrar "Add app" butonuna tıklayın
2. iOS ikonunu seçin
3. Bundle ID: `com.widgetmarketplace.atalarinsozu`
4. "Register app" butonuna tıklayın
5. `GoogleService-Info.plist` dosyasını indirin
6. Bu dosyayı projenizde `ios/Runner/` klasörüne koyun
7. Firebase kurulum adımlarını tamamlayın

## Adım 10: Firestore Veritabanı İndeksleri

Firestore'da verimli sorgular için indeksler oluşturmanız gerekebilir. Bunlar:

1. `proverbs` koleksiyonu için:
   - `type` alanına göre indeks
   - `theme_tags` alanına göre indeks
   - `created_at` alanına göre indeks

2. `themes` koleksiyonu için:
   - `is_premium` alanına göre indeks

Bu indeksler, uygulama çalıştığında Firestore'dan otomatik olarak oluşturulabilir veya manuel olarak ekleyebilirsiniz.

## Adım 11: Firestore Koleksiyonları Oluşturma

Firebase Console'da manuel olarak şu koleksiyonları oluşturun:

### 1. proverbs koleksiyonu
- Sample veri olarak `proverbs_sample.csv` dosyasındaki verileri kullanın
- Veya Firebase Console'da manuel olarak birkaç örnek ekleyin

### 2. themes koleksiyonu
Aşağıdaki 5 temayı manuel olarak ekleyin:

```json
{
  "id": "minimalist_white",
  "name": "Minimalist Beyaz",
  "preview_image_url": "",
  "is_premium": false,
  "colors": {
    "background": "#FFFFFF",
    "text": "#000000",
    "accent": "#3B82F6"
  },
  "font_family": "SFProDisplay",
  "layout_style": "centered"
}
```

Diğer 4 temayı da benzer şekilde ekleyin.

### 3. daily_proverb koleksiyonu
```json
{
  "date": "2026-07-28",
  "proverb_id": 1,
  "theme_id": "minimalist_white"
}
```

## Adım 12: Firebase Kurulum Dosyalarını Projeye Entegre

Firebase kurulum dosyalarını projeye ekledikten sonra:

1. `firebase_options.dart.template` dosyasını `firebase_options.dart` olarak kopyalayın
2. Firebase Console'dan aldığınız bilgilerle template dosyasını güncelleyin
3. `lib/main.dart` dosyasında Firebase initialization'ı kontrol edin

## Güvenlik Kuralları (Firestore)

Test modundan sonra güvenlik kurallarını güncelleyin:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Proverbs - herkes okuyabilir, sadece admin yazabilir
    match /proverbs/{proverbId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    // Themes - herkes okuyabilir, sadece admin yazabilir
    match /themes/{themeId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    // Users - sadece ilgili kullanıcı okuyabilir ve yazabilir
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Daily proverb - herkes okuyabilir
    match /daily_proverb/{date} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
  }
}
```

## Kurulum Sonrası

Firebase kurulumu tamamlandıktan sonra:

1. Flutter projenizde Firebase dependencies'lerini kontrol edin
2. Firebase initialization kodunu test edin
3. Firestore'dan veri çekmeyi deneyin
4. Authentication servisini test edin

Bu kurulum tamamlandıktan sonra uygulamayı çalıştırabilirsiniz.