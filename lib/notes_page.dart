import 'package:flutter/material.dart';
import 'database_helper.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  // Kullanıcının girdiği not metnini kontrol eder
  final TextEditingController noteController = TextEditingController();

  // SQLite veritabanından gelen notları tutar
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();

    // Sayfa açıldığında notları yükler
    loadNotes();
  }

  // SQLite veritabanından notları okur
  Future<void> loadNotes() async {
    final db = await DatabaseHelper.instance.database;

    final data = await db.query('notes');

    setState(() {
      notes = data;
    });
  }

  // Yeni notu SQLite veritabanına ekler
  Future<void> addNote() async {
    if (noteController.text.isNotEmpty) {
      final db = await DatabaseHelper.instance.database;

      await db.insert(
        'notes',
        {
          'text': noteController.text,
        },
      );

      noteController.clear();

      // Not eklendikten sonra listeyi günceller
      await loadNotes();
    }
  }

  // Seçilen notu SQLite veritabanından siler
  Future<void> deleteNote(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );

    // Silme işleminden sonra listeyi günceller
    await loadNotes();
  }

  // TextEditingController bellekten temizlenir
  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notlarım"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // Kullanıcının not girmesi için metin alanı
            TextField(
              controller: noteController,

              decoration: const InputDecoration(
                labelText: "Not yaz",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // Yeni not ekleme butonu
            ElevatedButton.icon(
              onPressed: addNote,
              icon: const Icon(Icons.add),
              label: const Text("Not Ekle"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: notes.isEmpty
                  ? const Center(
                child: Text(
                  "Henüz not eklenmedi.",
                ),
              )
                  : ListView.builder(
                itemCount: notes.length,

                // Not listesini ekranda oluşturur
                itemBuilder: (context, index) {
                  final note = notes[index];

                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.note),

                      title: Text(note['text']),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        // Seçilen notu siler
                        onPressed: () =>
                            deleteNote(note['id']),
                      ),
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