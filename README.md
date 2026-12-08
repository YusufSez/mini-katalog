# Mini Katalog

Flutter ile geliştirilmiş **Mini Katalog Uygulaması**. Eğitim kapsamında ürün listeleme, arama/filtreleme, ürün detayı ve basit sepet simülasyonu içerir.

## Kısa açıklama

Uygulama; ana sayfa, GridView tabanlı ürün listesi, route arguments ile ürün detayı ve sepete ekleme akışını gösterir. Veriler `wantapi.com` ürün JSON’unun yerel kopyasından (`assets/data/products.json`) okunur. Banner görseli `Image.asset` ile yüklenir. Ek Flutter paketi kullanılmamıştır (`material.dart` yeterlidir).

## Kullanılan Flutter sürümü

- **Flutter:** 3.50.2 (stable)
- **Dart:** 3.14.2

## Özellikler

- Ana sayfa (banner + kategori chip’leri + öne çıkan ürünler)
- Ürün listesi (`GridView.builder`)
- Basit arama ve kategori filtreleme
- Ürün detayı (Named Route + Route Arguments)
- Sepet simülasyonu (adet artır/azalt, sil, temizle, toplam)
- `Product.fromJson` / `toJson` model yapısı
- Asset yönetimi (JSON + banner)

## Gereksinimler

- Flutter SDK
- Android Emulator veya fiziksel Android cihaz
- (iOS için macOS + Xcode)

## Çalıştırma adımları

```bash
cd mini_katalog
flutter pub get
flutter run
```

Analiz ve test:

```bash
flutter analyze
flutter test
```

## Proje yapısı

```text
lib/
  main.dart                 # MaterialApp, named routes, CartScope
  models/product.dart       # Product + CartItem (fromJson/toJson)
  screens/
    home_screen.dart
    product_list_screen.dart
    product_detail_screen.dart
    cart_screen.dart
  services/
    product_service.dart    # JSON asset okuma + filtre
    cart_state.dart         # Basit sepet state
  theme/app_theme.dart
  widgets/
    product_card.dart
    cart_badge_button.dart
assets/
  data/products.json
  images/banner.png
screenshots/                # Uygulama ekran görüntüleri
```

## Veri kaynakları (eğitim amaçlı)

- Banner: https://wantapi.com/assets/banner.png
- Ürünler: https://wantapi.com/products.php

Bu adresler gerçek bir e-ticaret altyapısını temsil etmez; veri modelleme ve listeleme mantığını öğretmek için kullanılmıştır.

## Ekran görüntüleri

### Ana sayfa
![Ana sayfa](screenshots/01_home.png)

### Ürün listesi
![Ürün listesi](screenshots/02_product_list.png)

### Ürün detayı
![Ürün detayı](screenshots/03_product_detail.png)

### Sepet
![Sepet](screenshots/04_cart.png)
