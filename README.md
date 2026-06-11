# 🎓 EduMap Campus

EduMap Campus, Bandırma Onyedi Eylül Üniversitesi öğrencileri için geliştirilmiş Flutter tabanlı bir kampüs rehberi mobil uygulamasıdır. Uygulama, öğrencilerin kampüs içerisindeki önemli noktalara kolayca ulaşmasını, favori mekanlarını kaydetmesini ve kişisel notlarını saklamasını amaçlamaktadır.

## 📱 Proje Özeti

EduMap Campus, üniversite yaşamını kolaylaştırmak amacıyla geliştirilmiş kullanıcı dostu bir mobil uygulamadır. Öğrenciler kampüs haritasını görüntüleyebilir, kampüs içerisindeki önemli noktalar hakkında bilgi alabilir, favori mekanlarını kaydedebilir ve kişisel notlarını uygulama içerisinde saklayabilir.

---

## ✨ Özellikler

* 🗺️ Google Maps destekli kampüs haritası
* 📍 Kampüs içerisindeki önemli noktaların listelenmesi
* 🔍 Mekan arama özelliği
* ℹ️ Mekan detay ekranları
* ❤️ Favori mekanları kaydetme
* 📝 Kişisel not ekleme ve silme
* 💾 SQLite ile yerel veri saklama
* 🏫 Bandırma Onyedi Eylül Üniversitesi Merkez Kampüs sınırlarının harita üzerinde gösterimi

---

## 🛠️ Kullanılan Teknolojiler

* Flutter
* Dart
* Google Maps Flutter
* SQLite (sqflite)
* Shared Preferences
* Android Studio
* Git & GitHub

---

## 📸 Uygulama Ekranları

* Ana Sayfa
* Kampüs Haritası
* Kampüs Noktaları
* Mekan Detay Sayfası
* Favoriler
* Notlarım

---

## 🗄️ Veri Yönetimi

Bu projede yerel veritabanı olarak **SQLite** kullanılmıştır.

SQLite üzerinde aşağıdaki tablolar oluşturulmuştur:

### Notes

Kullanıcının kişisel notlarını saklar.

| Alan | Tür     |
| ---- | ------- |
| id   | INTEGER |
| text | TEXT    |

### Favorites

Favori mekanları saklar.

| Alan | Tür     |
| ---- | ------- |
| id   | INTEGER |
| name | TEXT    |

---

## 🌍 Dış Servis Entegrasyonu

Uygulamada **Google Maps API** kullanılarak kampüs haritası entegrasyonu gerçekleştirilmiştir.

* Kampüs merkezi gösterimi
* Marker kullanımı
* Polygon ile kampüs sınırlarının belirtilmesi
* Yakınlaştırma/Uzaklaştırma sınırlandırması

---

## 🎯 Ders Kapsamındaki Gereksinimlerin Karşılanması

| Gereksinim                          | Durum             |
| ----------------------------------- | ----------------- |
| Flutter ile geliştirme              | ✅                 |
| En az 3 ekran                       | ✅                 |
| Yerel/Bulut veritabanı kullanımı    | ✅ SQLite          |
| API veya konum servisi entegrasyonu | ✅ Google Maps API |
| Modern kullanıcı arayüzü            | ✅                 |
| Kod açıklamaları (Comment Line)     | ✅                 |
| GitHub üzerinde paylaşım            | ✅                 |

---

## 👨‍💻 Geliştirici

**Doğasu Işık**

Bandırma Onyedi Eylül Üniversitesi

Mobil Uygulama Geliştirme Dersi Projesi

2026

---

## 🔗 GitHub Repository

Bu projenin kaynak kodlarına aşağıdaki bağlantıdan ulaşabilirsiniz:

https://github.com/dogasuisik/eduMap_Campus
