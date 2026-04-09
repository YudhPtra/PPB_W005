import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';

class FirestoreService {
  final CollectionReference notes = FirebaseFirestore.instance.collection('notes');

  Future<void> addNote(Note note) {
    return notes.add(note.toMap());
  }

  Stream<List<Note>> getNotesStream() {
    return notes.orderBy('tgl', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Note.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<void> updateNote(Note note) {
    return notes.doc(note.id).update(note.toMap());
  }

  Future<void> deleteNote(String id) {
    return notes.doc(id).delete();
  }
}