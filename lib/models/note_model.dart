import 'package:cloud_firestore/cloud_firestore.dart';

class Note {
  String? id;
  String title;
  String content;
  DateTime tgl;
  String label;

  Note({this.id, required this.title, required this.content, required this.tgl, required this.label});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'tgl': Timestamp.fromDate(tgl),
      'label': label,
    };
  }

  factory Note.fromMap(String id, Map<String, dynamic> data) {
    return Note(
      id: id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      tgl: (data['tgl'] as Timestamp).toDate(),
      label: data['label'] ?? '',
    );
  }
}