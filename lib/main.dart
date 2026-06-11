import 'package:flutter/material.dart';
import 'favorites_page.dart';
import 'notes_page.dart';
import 'map_page.dart';
import 'places_page.dart';

void main() {
  // Flutter uygulamasını başlatır
  runApp(const EduMapApp());
}

class EduMapApp extends StatelessWidget {
  const EduMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Debug yazısını kaldırır
      debugShowCheckedModeBanner: false,

      title: 'EduMap Campus',

      // Uygulamanın genel tema ayarları
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      // İlk açılacak ekran
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Ana sayfadaki butonları oluşturan yardımcı fonksiyon
  Widget buildButton(
      BuildContext context,
      String title,
      IconData icon,
      VoidCallback onTap,
      Color color,
      ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onTap,

        icon: Icon(icon),

        label: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18),
          ),
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("EduMap Campus"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              // Uygulama logosu
              const Icon(
                Icons.school,
                size: 100,
                color: Colors.blue,
              ),

              const SizedBox(height: 20),

              // Karşılama mesajı
              const Text(
                "Kampüs Rehberine Hoş Geldin!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              // Kampüs Haritası ekranına geçiş
              buildButton(
                context,
                "Kampüs Haritası",
                Icons.map,
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapPage(),
                    ),
                  );
                },
                Colors.blue,
              ),

              const SizedBox(height: 20),

              // Kampüs Noktaları ekranına geçiş
              buildButton(
                context,
                "Kampüs Noktaları",
                Icons.location_city,
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PlacesPage(),
                    ),
                  );
                },
                Colors.orange,
              ),

              const SizedBox(height: 20),

              // Favoriler ekranına geçiş
              buildButton(
                context,
                "Favoriler",
                Icons.favorite,
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const FavoritesPage(),
                    ),
                  );
                },
                Colors.red,
              ),

              const SizedBox(height: 20),

              // Notlar ekranına geçiş
              buildButton(
                context,
                "Notlarım",
                Icons.note,
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const NotesPage(),
                    ),
                  );
                },
                Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}