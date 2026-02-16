# Mini Katalog Uygulaması (Final Sürüm) — Alimert Yaşar

## Özellikler
- Ürünleri grid görünümünde listeleme
- Arama (başlık içinde)
- Ürün detay sayfası
- Sepete ekle/çıkar (simülasyon)
- Sepet sayfası ve toplam tutar
- İnternetten veri çekme (HttpClient ile, ek paket yok)
- İnternet yoksa yerel demo veriye otomatik dönüş

## Kurulum
1) Flutter projesi oluştur:
   flutter create mini_katalog_alimert
2) Bu klasördeki **lib/** ve **assets/** klasörlerini kendi projenin içine kopyala.
3) pubspec.yaml içindeki assets satırlarını kendi pubspec.yaml dosyana ekle:
   assets:
     - assets/images/
4) Paketleri al:
   flutter pub get
5) Çalıştır:
   flutter run

Not: Android'de internet kullanımı için genelde ek izin gerekmez; sorun yaşarsan AndroidManifest.xml içine INTERNET izni ekleyebilirsin.
