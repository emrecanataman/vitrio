---
name: Vitrio
description: Android ürün kataloğu için Sergi etiketi
colors:
  primary: "#337475"
  secondary: "#FF9900"
  ink: "#232F3E"
  surface: "#FFFFFF"
  field: "#F2F2F2"
  muted: "#526170"
typography:
  headlineSmall:
    fontSize: "24sp"
    fontWeight: 700
  titleLarge:
    fontSize: "22sp"
    fontWeight: 700
  titleMedium:
    fontSize: "16sp"
    fontWeight: 700
    lineHeight: 1.25
  bodyLarge:
    fontSize: "16sp"
    fontWeight: 400
  bodyMedium:
    fontSize: "14sp"
    fontWeight: 400
    lineHeight: 1.35
  labelLarge:
    fontSize: "14sp"
    fontWeight: 700
rounded:
  control: "10dp"
  photo: "12dp"
spacing:
  caption: "4dp"
  section: "24dp"
  edge: "20dp"
  inset: "12dp"
components:
  search:
    backgroundColor: "{colors.field}"
    rounded: "{rounded.control}"
  filter:
    backgroundColor: "{colors.secondary}"
    textColor: "{colors.ink}"
    typography: "{typography.labelLarge}"
    rounded: "{rounded.control}"
  product:
    textColor: "{colors.ink}"
    typography: "{typography.titleMedium}"
  reset:
    textColor: "{colors.primary}"
  detail-bar:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.ink}"
---

# Design System: Vitrio

## Overview

**Sergi etiketi**

Vitrio’te her ürünün kendi alanı var. Beyaz zeminde kare fotoğrafın hemen altında model adı ve kısa tanıtım yer alır.

Yan yana duran ürünlerin fiyatları aynı hizada biter. Detaya geçince aynı fotoğraf büyür ve etiketin altında teknik bilgiler açılır.

- Tam kadraj fotoğraf
- Çerçevesiz iki sütun
- Petrol rengi fiyatlar

## Colors

Beyaz zeminde lacivert metin ve gri mavi açıklamalar kullanılır. Petrol rengi fiyatı, arama odağını ve sıfırlama eylemini belirtir. Turuncu zemin fiyat filtresini öne çıkarır. Açık gri, arama alanını ve yüklenemeyen görselin yerini gösterir.

## Typography

Android’de Flutter Material metin stilleri sistemin yazı ölçeğini izler. Detayda ürün adı en büyük, fiyat ikinci büyük metindir. Listede model adıyla fiyat aynı ağırlıktadır.

## Layout

Güvenli alanın iki yanında 20 dp boşluk kalır. İki eş sütun ve satırlar arasında 24 dp vardır. Detay fotoğrafı ortalanır ve en fazla 380 dp genişler. Teknik özelliklerde ad ve değer sütunları 12 dp arayla 1:2 oranında bölünür.

## Elevation & Depth

Ürünler beyaz zeminde gölgesiz durur. Detay çubuğu kaydırma sırasında yükselmez.

## Shapes

Arama ve filtre köşeleri 10 dp, görseller ve ürünün dokunma alanı 12 dp yarıçaplıdır.

## Components

- Arama odağında 2 dp petrol çizgi belirir. Yazı girildiğinde temizleme düğmesi görünür.
- Fiyat düğmesi en az 48 dp yüksekliğindedir. Seçimde ayar simgesi onaya dönüşür. Sonuç sayısının yanındaki etiket seçimi kaldırır.
- Klavye açıkken, arama veya filtre etkinken 2118:474 oranlı tanıtım görseli gizlenir.
- Kare fotoğraftan 10 dp sonra model adı gelir. 4 dp altında tanıtım yer alır. İkisi de en fazla ikişer satırdır. Ürüne dokununca fotoğraf Hero geçişiyle büyür.
- Sonuç bulunamazsa “Tüm ürünleri göster” aramayı ve filtreyi temizler. Detay çubuğundaki geri düğmesi liste seçimlerini korur.

## Do's and Don'ts

### Do:

- **Do** WantAPI fotoğraflarını özgün oranlarında göster.
- **Do** Metin büyüdüğünde ürün satırının yüksekliğini artır.

### Don't:

- **Don't** Fotoğrafın üzerine fiyat veya rozet bindirme.
- **Don't** Ürünleri gölgeyle ayırma.

## A03 marka ve sepet

Vitrio ana logosu katalog başlığındadır. Turuncu ve petrol rolleri korunur. Sepette ürünler gölgesiz satırlarda ve tam sayı USD hesabıyla görünür.
