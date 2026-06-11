import 'package:flutter/material.dart';
import 'database_helper.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  // SQLite veritabanından gelen favori mekanları tutar
  List<Map<String, dynamic>> favoritePlaces = [];

  @override
  void initState() {
    super.initState();

    // Sayfa açıldığında favorileri yükler
    loadFavorites();
  }

  // SQLite veritabanından favori mekanları okur
  Future<void> loadFavorites() async {
    final data = await DatabaseHelper.instance.getFavorites();

    setState(() {
      favoritePlaces = data;
    });
  }

  // Seçilen favori mekanı SQLite veritabanından siler
  Future<void> deleteFavorite(int id) async {
    await DatabaseHelper.instance.deleteFavorite(id);

    // Silme işleminden sonra listeyi günceller
    await loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favoriler"),
      ),
      body: favoritePlaces.isEmpty
          ? const Center(
        child: Text("Henüz favori mekan yok."),
      )
          : ListView.builder(
        itemCount: favoritePlaces.length,

        // Favori mekan listesini ekranda oluşturur
        itemBuilder: (context, index) {
          final favorite = favoritePlaces[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(
                Icons.favorite,
                color: Colors.red,
              ),
              title: Text(favorite['name']),
              subtitle: const Text(
                "SQLite veritabanında kayıtlı",
              ),
              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                // Seçilen favoriyi siler
                onPressed: () => deleteFavorite(favorite['id']),
              ),
            ),
          );
        },
      ),
    );
  }
}