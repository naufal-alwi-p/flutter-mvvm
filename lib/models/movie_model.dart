import 'package:flutter_dotenv/flutter_dotenv.dart';

class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;

  Movie({
    required this.title,
    required this.year,
    required this.poster,
    required this.imdbID,
  });

  // Factory method untuk mengubah JSON menjadi Object Movie
  factory Movie.fromJson(Map<String, dynamic> json) {
    print(json);
    return Movie(
      title: json['Title'] ?? 'No Title',
      year: json['Year'] ?? 'N/A',
      poster: (json['Poster'] != null && json['Poster'] != "N/A") 
          ? json['Poster'] 
          : dotenv.env['DUMMY_POSTER_URL'],
      imdbID: json['imdbID'] ?? '',
    );
  }
}
