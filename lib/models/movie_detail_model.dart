import 'package:flutter_dotenv/flutter_dotenv.dart';

class MovieDetail {
  final String title;
  final String year;
  final String poster;
  final String plot;
  final String director;
  final String genre;

  MovieDetail({
    required this.title,
    required this.year,
    required this.poster,
    required this.plot,
    required this.director,
    required this.genre,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: (json['Poster'] != null && json['Poster'] != "N/A") 
          ? json['Poster'] 
          : dotenv.env['DUMMY_POSTER_URL'],
      plot: json['Plot'] ?? 'Deskripsi tidak tersedia',
      director: json['Director'] ?? 'N/A',
      genre: json['Genre'] ?? 'N/A',
    );
  }
}
