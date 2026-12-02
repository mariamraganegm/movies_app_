import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/movies_model.dart';

class WatchlistPrefs {
  static const String _key = 'profile_watch_list';

  static Future<void> save(List<Movie> movies) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      movies
          .map(
            (m) => {
          'id': m.id,
          'title': m.title,
          'rating': m.rating,
          'imageUrl': m.imageUrl,
        },
      )
          .toList(),
    );
    await prefs.setString(_key, encoded);
  }

  static Future<List<Movie>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return const [];

    try {
      final List decoded = jsonDecode(raw);
      return decoded.map((e) {
        final map = Map<String, dynamic>.from(e as Map);
        return Movie(
          id: (map['id'] ?? 0) as int,
          title: (map['title'] ?? '') as String,
          rating: ((map['rating'] ?? 0) as num).toDouble(),
          imageUrl: (map['imageUrl'] ?? '') as String,
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }
}