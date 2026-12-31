import 'dart:convert';

class SavedBookmark {
  const SavedBookmark({
    required this.id,
    required this.title,
    required this.sourceGuide,
  });

  final String id;
  final String title;
  final String sourceGuide;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'sourceGuide': sourceGuide,
      };

  factory SavedBookmark.fromJson(Map<String, dynamic> json) => SavedBookmark(
        id: json['id'] as String,
        title: json['title'] as String,
        sourceGuide: json['sourceGuide'] as String,
      );
}

class CustomNote {
  const CustomNote({
    required this.id,
    required this.title,
    required this.body,
  });

  final String id;
  final String title;
  final String body;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
      };

  factory CustomNote.fromJson(Map<String, dynamic> json) => CustomNote(
        id: json['id'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
      );
}

class SavedInfoService {
  static const List<SavedBookmark> defaultBookmarks = [
    SavedBookmark(
      id: 'bm-1',
      title: '4-Hour Closed Refrigerator Rule',
      sourceGuide: 'Food Safety',
    ),
    SavedBookmark(
      id: 'bm-2',
      title: 'Run generators ≥6 m (20 ft) outdoors',
      sourceGuide: 'Electrical Safety',
    ),
  ];

  static const List<CustomNote> defaultNotes = [
    CustomNote(
      id: 'note-1',
      title: 'Main Breaker & Shutoff Location',
      body: 'Located on the east garage wall; flashlight hung on hook beside panel.',
    ),
  ];

  static String exportJson({
    required List<SavedBookmark> bookmarks,
    required List<CustomNote> notes,
  }) {
    return const JsonEncoder.withIndent('  ').convert({
      'bookmarks': bookmarks.map((b) => b.toJson()).toList(),
      'notes': notes.map((n) => n.toJson()).toList(),
    });
  }

  static ({List<SavedBookmark> bookmarks, List<CustomNote> notes}) importJson(
    String rawJson,
  ) {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final bookmarks = (decoded['bookmarks'] as List<dynamic>? ?? [])
        .map((e) => SavedBookmark.fromJson(e as Map<String, dynamic>))
        .toList();
    final notes = (decoded['notes'] as List<dynamic>? ?? [])
        .map((e) => CustomNote.fromJson(e as Map<String, dynamic>))
        .toList();
    return (bookmarks: bookmarks, notes: notes);
  }
}
