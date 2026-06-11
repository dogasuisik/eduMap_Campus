import 'package:flutter/material.dart';
import 'database_helper.dart';

class PlaceDetailPage extends StatelessWidget {
  // Mekanın adı
  final String name;

  // Mekanın kategorisi
  final String category;

  // Mekan açıklaması
  final String description;

  // Mekanın çalışma saatleri
  final String hours;

  // Mekandaki Wi-Fi bilgisi
  final String wifi;

  // Mekandaki çalışma alanı bilgisi
  final String studyArea;

  const PlaceDetailPage({
    super.key,
    required this.name,
    required this.category,
    required this.description,
    required this.hours,
    required this.wifi,
    required this.studyArea,
  });

  // Mekanı SQLite veritabanına favori olarak kaydeder
  Future<void> addToFavorites(BuildContext context) async {
    await DatabaseHelper.instance.addFavorite(name);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$name favorilere eklendi")),
    );
  }

  // Detay bilgisini ikonlu kart yapısında gösterir
  Widget infoRow(IconData icon, String title, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Mekan simgesi
            const Icon(
              Icons.location_on,
              size: 90,
              color: Colors.blue,
            ),

            // Mekan adı
            Text(
              name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Mekan kategorisi
            Text(
              category,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            // Mekan detay kartları
            infoRow(Icons.info, "Açıklama", description),
            infoRow(Icons.access_time, "Çalışma Saatleri", hours),
            infoRow(Icons.wifi, "Wi-Fi", wifi),
            infoRow(Icons.school, "Çalışma Alanı", studyArea),

            const Spacer(),

            // Favorilere ekleme butonu
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => addToFavorites(context),
                icon: const Icon(Icons.favorite),
                label: const Text("Favorilere Ekle"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}