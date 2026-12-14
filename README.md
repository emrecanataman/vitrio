# Vitrio - Mini Katalog Uygulaması

<img src="assets/images/brand/vitrio-logo-dark.png" alt="Vitrio logosu" width="320">

Flutter ve Dart ile eğitim ve pratik amacıyla geliştirilen Android katalog uygulaması.

Android için çevrimdışı teknoloji kataloğu. Ürünleri fotoğraflarından keşfedin,
ada göre arayın, USD fiyatına göre süzün ve teknik özelliklerini inceleyin.
Ürün detayları, sepet adedi ve checkout simülasyonu içerir.

## Ortam

Flutter 3.50.3 stable (Dart 3.14.3), Android Studio JBR 25, Android SDK Platform 36,
Build Tools 36.0.0, Platform Tools, Command-line Tools ve NDK 28.2.13676358.
`flutter doctor -v` ile Android araç zincirini kontrol edin.

## Yerel veri

Proje kökünde `assets/data/` dizinini oluşturun. [WantAPI ürün yanıtını](https://wantapi.com/products.php)
değiştirmeden UTF-8 olarak `assets/data/products.json` yoluna kaydedin.
Kök nesnede `status` değeri `success`, `data` alanı bir ürün listesi olmalıdır.
Kaynak eğitim ve test amaçlıdır. Yeniden dağıtım izni doğrulanmadığından JSON ve
WantAPI görsellerini Git'e eklemeyin.

`assets/images/wantapi/` dizinini oluşturun. [Bannerı](https://wantapi.com/assets/banner.png)
`banner.png` adıyla bu dizine kaydedin. `data` listesindeki her ürünün `image`
adresini açıp özgün dosya adını koruyarak aynı dizine kaydedin. Örneğin
`https://wantapi.com/assets/images/iphone.png` için hedef
`assets/images/wantapi/iphone.png` olur. A02 verisinde 20 ürün ve bannerla
birlikte 21 PNG bulunur. Eksik görselin yerinde bir simge gösterilir.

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

## Sepet

Ürün detayından sepete ekleyin. Sepette adet değiştirin veya ürünü çıkarın. Siparişi tamamla yalnızca yerel simülasyondur, gerçek ödeme yapılmaz.

## Ekran görüntüleri

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/main_screen.png" alt="Ana ekran" width="240"></td>
    <td align="center"><img src="docs/screenshots/filter.png" alt="Filtre uygulanması" width="240"></td>
    <td align="center"><img src="docs/screenshots/cart.png" alt="Dolu sepet ekranı" width="240"></td>
    <td align="center"><img src="docs/screenshots/empty_cart.png" alt="Boş sepet ekranı" width="240"></td>
    <td align="center"><img src="docs/screenshots/checkout.png" alt="Checkout bildirimi" width="240"></td>
  </tr>
  <tr>
    <td align="center">Ana ekran</td>
    <td align="center">Filtre uygulanması</td>
    <td align="center">Dolu sepet</td>
    <td align="center">Boş sepet</td>
    <td align="center">Checkout bildirimi</td>
  </tr>
</table>

Gerçek Samsung cihazından alınmıştır. 

## Kaynak

Ürün verileri ve görselleri proje yönergesindeki [WantAPI](https://wantapi.com/products.php)
kaynağından yerel eğitim kullanımı için alınır. Kaynağa atıf, kamuya açık yeniden
dağıtım izni anlamına gelmez.
