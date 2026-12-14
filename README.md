# Mini Katalog

Android için Flutter uygulaması. Yerel JSON dosyasını okur ve yüklenen ürün sayısını gösterir.

## Ortam

Flutter 3.50.3 stable (Dart 3.14.3), Android Studio JBR 25, Android SDK Platform 36,
Build Tools 36.0.0, Platform Tools, Command-line Tools ve NDK 28.2.13676358.
`flutter doctor -v` ile Android araç zincirini kontrol edin.

## Yerel veri

Proje kökünde `assets/data/` dizinini oluşturun. [WantAPI ürün yanıtını](https://wantapi.com/products.php)
değiştirmeden UTF-8 olarak `assets/data/products.json` yoluna kaydedin.
Kök nesnede `status` değeri `success`, `data` alanı bir ürün listesi olmalıdır.
Kaynak eğitim ve test amaçlıdır. Yeniden dağıtım izni doğrulanmadığından JSON ve
WantAPI görsellerini Git'e eklemeyin. Yerel WantAPI görselleri için ayrılan yol
`assets/images/wantapi/` dizinidir. Bu sürüm görsel gerektirmez.

## Doğrulama ve çalıştırma

Proje kökünde aşağıdaki komutları çalıştırın. İlk derleme Gradle ve Maven
bağımlılıkları için internet gerektirebilir.

```sh
flutter pub get
flutter analyze
flutter test
flutter build apk --debug --target-platform android-arm64
```

USB hata ayıklaması açık ARM64 telefonu bağlayın ve bilgisayarı yetkilendirin.
`flutter devices` çıktısındaki Android cihaz kimliğini kullanarak
`flutter run -d <cihaz-kimliği>` çalıştırın.
