# 64 Squares Shop - Chess Equipment Catalog ♟️

Bu proje, Flutter ve Dart kullanılarak geliştirilmiş modern bir satranç ekipmanları katalog uygulamasıdır. Kullanıcıların ürünleri inceleyebileceği, detaylarına bakabileceği ve sepet yönetimi yapabileceği bir mimari sunar.

## ✨ Özellikler

- **Dinamik Ürün Listeleme:** Ürün verileri JSON formatında (`assets/data/products.json`) saklanmakta ve asenkron olarak çekilmektedir.
- **Master-Detail Mimarisi:** Ürün kartlarına tıklandığında detaylı açıklama ve teknik özelliklerin olduğu sayfaya geçiş.
- **Sepet Yönetimi:** Ürün ekleme, adet belirleme, sepetten çıkarma ve toplam fiyat hesaplama özellikleri.
- **Modern UI/UX:** Arama çubuğu, promosyon banner'ları ve optimize edilmiş Gridview yapısı.
- **Yerel Varlık Yönetimi:** Görsellerin hızlı yüklenmesi ve çevrimdışı destek için yerel dosya yolu (Local Assets) kullanımı.

## 🚀 Kullanılan Teknolojiler

- **Framework:** Flutter
- **Language:** Dart
- **Data Source:** JSON / Local Assets
- **State Management:** StatefulWidget & setState

## 📸 Ekran Görüntüleri





## 🛠️ Kurulum

1. Depoyu klonlayın: `git clone https://github.com/Aichyy03/64_squares_shop.git`
2. Paketleri yükleyin: `flutter pub get`
3. Uygulamayı çalıştırın: `flutter run`
