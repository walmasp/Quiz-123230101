import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailPage extends StatelessWidget {

  final MovieModel movie;

  const MovieDetailPage({super.key, required this.movie});

  Future<void> openWiki() async {
  final Uri url = Uri.parse(movie.movieUrl);

  await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  );
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Details"),
      ),

      body: Column(
        children: [

          // POSTER BESAR
          Image.network(
            movie.imgUrl,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      "${movie.title} (${movie.year})",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Directed by ${movie.director}",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(movie.synopsis),

                    const SizedBox(height: 15),

                    Text(
                      "Genre: ${movie.genre}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Casts: ${movie.casts.join(", ")}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [

                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 24,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          "Rated ${movie.rating}/10",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        )

                      ],
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          elevation: 0,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),

                        onPressed: openWiki,

                        child: const Text("Go to Wikipedia"),
                      ),
                    )

                  ],
                ),
              ),
            ),
          )

        ],
      ),
    );
  }
}