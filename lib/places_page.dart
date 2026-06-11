import 'package:flutter/material.dart';
import 'place_detail_page.dart';

class PlacesPage extends StatefulWidget {
  const PlacesPage({super.key});

  @override
  State<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends State<PlacesPage> {
  // Arama kutusuna yazılan metni tutar
  String searchText = "";

  // Kampüs içerisindeki mekan bilgilerini tutan liste
  final List<Map<String, String>> places = [
    {
      "name": "Bandırma Onyedi Eylül Üniversitesi",
      "category": "Merkez Yerleşke",
      "description": "Üniversitenin ana kampüs alanıdır.",
      "hours": "Her zaman açık",
      "wifi": "Var",
      "studyArea": "Kampüs genelinde çalışma alanları bulunur",
    },
    {
      "name": "Merkez Kütüphane",
      "category": "Eğitim Alanı",
      "description": "Öğrencilerin ders çalışabileceği sessiz kampüs alanı.",
      "hours": "08:00 - 22:00",
      "wifi": "Var",
      "studyArea": "Sessiz çalışma alanı var",
    },
    {
      "name": "Yemekhane",
      "category": "Yemek Alanı",
      "description": "Öğrencilerin yemek ihtiyaçlarını karşılayabileceği kampüs alanı.",
      "hours": "11:30 - 14:00",
      "wifi": "Yok",
      "studyArea": "Yok",
    },
    {
      "name": "Fakülte Binası",
      "category": "Akademik Alan",
      "description": "Derslikler, laboratuvarlar ve akademik birimler bulunur.",
      "hours": "08:30 - 17:30",
      "wifi": "Var",
      "studyArea": "Koridor çalışma alanları var",
    },
    {
      "name": "Öğrenci İşleri",
      "category": "İdari Birim",
      "description": "Öğrencilerin kayıt, belge ve akademik işlemlerini takip edebileceği birim.",
      "hours": "08:30 - 17:30",
      "wifi": "Var",
      "studyArea": "Yok",
    },
    {
      "name": "Kampüs Kafe",
      "category": "Sosyal Alan",
      "description": "Öğrencilerin mola verebileceği ve sosyalleşebileceği alan.",
      "hours": "09:00 - 20:00",
      "wifi": "Var",
      "studyArea": "Grup çalışması için uygun",
    },
    {
      "name": "Spor Alanı",
      "category": "Spor Alanı",
      "description": "Öğrenciler için spor ve aktivite alanı.",
      "hours": "10:00 - 21:00",
      "wifi": "Yok",
      "studyArea": "Yok",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Arama metnine göre mekan listesini filtreler
    final filteredPlaces = places.where((place) {
      final name = place["name"]!.toLowerCase();
      final category = place["category"]!.toLowerCase();
      final query = searchText.toLowerCase();

      return name.contains(query) || category.contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kampüs Noktaları"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Kullanıcının mekan araması yapmasını sağlar
            TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: const InputDecoration(
                labelText: "Mekan ara",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: filteredPlaces.length,

                // Filtrelenmiş mekanları liste olarak gösterir
                itemBuilder: (context, index) {
                  final place = filteredPlaces[index];

                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.place,
                        color: Colors.blue,
                      ),
                      title: Text(place["name"]!),
                      subtitle: Text(place["category"]!),
                      trailing: const Icon(Icons.arrow_forward_ios),

                      // Tıklanan mekanın detay sayfasına geçiş yapar
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlaceDetailPage(
                              name: place["name"]!,
                              category: place["category"]!,
                              description: place["description"]!,
                              hours: place["hours"]!,
                              wifi: place["wifi"]!,
                              studyArea: place["studyArea"]!,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}