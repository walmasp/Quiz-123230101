// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';
import 'login_page.dart';

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {

  List<bool> added = List.generate(movieList.length, (index) => false);

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async => false,

      child: Scaffold(
        appBar: AppBar(
          title: const Text("Movie List"),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
            )
          ],
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                "Welcome, Alma Wulan!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: ListView.builder(
                  itemCount: movieList.length,

                  itemBuilder: (context, index) {

                    final movie = movieList[index];

                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                        side: BorderSide(color: Colors.grey.shade400),
                      ),

                      margin: const EdgeInsets.only(bottom: 16),

                      child: InkWell(
                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MovieDetailPage(movie: movie),
                            ),
                          );

                        },

                        child: Padding(
                          padding: const EdgeInsets.all(12),

                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Image.network(
                                movie.imgUrl,
                                width: 70,
                                height: 90,
                                fit: BoxFit.cover,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [

                                    Text(
                                      "${movie.title} (${movie.year})",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      movie.genre,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Row(
                                      children: [

                                        const Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                          size: 18,
                                        ),

                                        const SizedBox(width: 4),

                                        Text("${movie.rating}/10")

                                      ],
                                    )

                                  ],
                                ),
                              ),

                              IconButton(
                                icon: Icon(
                                  added[index]
                                      ? Icons.bookmark
                                      : Icons.bookmark_border,
                                  color: added[index]
                                      ? Colors.blue
                                      : Colors.black,
                                ),

                                onPressed: () {

                                  setState(() {
                                    added[index] = !added[index];
                                  });

                                },
                              )

                            ],
                          ),
                        ),
                      ),
                    );

                  },
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}