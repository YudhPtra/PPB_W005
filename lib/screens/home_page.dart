import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/firestore_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirestoreService _firestoreService = FirestoreService();
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final labelController = TextEditingController();

  void logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, 'login');
  }

  void openNoteBox({Note? note}) {
    if (note != null) {
      titleController.text = note.title;
      contentController.text = note.content;
      labelController.text = note.label;
    } else {
      titleController.clear();
      contentController.clear();
      labelController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(note == null ? "Add Note" : "Edit Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(hintText: "Title")),
            TextField(controller: contentController, decoration: const InputDecoration(hintText: "Content")),
            TextField(controller: labelController, decoration: const InputDecoration(hintText: "Label")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (note == null) {
                _firestoreService.addNote(Note(
                  title: titleController.text,
                  content: contentController.text,
                  tgl: DateTime.now(),
                  label: labelController.text,
                ));
              } else {
                _firestoreService.updateNote(Note(
                  id: note.id,
                  title: titleController.text,
                  content: contentController.text,
                  tgl: DateTime.now(), 
                  label: labelController.text,
                ));
              }
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid Notes"),
        actions: [IconButton(onPressed: logout, icon: const Icon(Icons.logout))],
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => openNoteBox(), child: const Icon(Icons.add)),
      body: StreamBuilder<List<Note>>(
        stream: _firestoreService.getNotesStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final notes = snapshot.data!;
          
          if (notes.isEmpty) {
            return const Center(child: Text("No notes yet."));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8, // Disesuaikan sedikit lebih tinggi untuk waktu detail
            ),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              
              // Format Waktu Detail: Jam:Menit:Detik
              String hour = note.tgl.hour.toString().padLeft(2, '0');
              String minute = note.tgl.minute.toString().padLeft(2, '0');
              String second = note.tgl.second.toString().padLeft(2, '0');
              
              // Format Tanggal: Tanggal-Bulan-Tahun
              String formattedDate = "${note.tgl.day}-${note.tgl.month}-${note.tgl.year}";
              
              // Gabungan untuk tampilan unik
              String fullTimestamp = "$hour:$minute:$second\n$formattedDate";

              return Card(
                color: Colors.blue[50],
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              note.title, 
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            fullTimestamp, 
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontSize: 8, color: Colors.grey, height: 1.2),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        note.label, 
                        style: const TextStyle(fontSize: 10, color: Colors.blue, fontWeight: FontWeight.bold)
                      ),
                      const Divider(),
                      Expanded(
                        child: Text(
                          note.content, 
                          overflow: TextOverflow.ellipsis, 
                          maxLines: 4,
                          style: const TextStyle(fontSize: 12),
                        )
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, size: 16, color: Colors.orange), 
                            onPressed: () => openNoteBox(note: note),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.delete, size: 16, color: Colors.red), 
                            onPressed: () => _firestoreService.deleteNote(note.id!),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}