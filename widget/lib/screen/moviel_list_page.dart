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

  // menyimpan status Add To List tiap movie
  List<bool> added = List.generate(movieList.length, (index) => false);

  @override
  Widget build(BuildContext context) {

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async => false, // disable tombol back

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

        body: ListView.builder(
          itemCount: movieList.length,

          itemBuilder: (context, index) {

            final movie = movieList[index];

            return Card(
              margin: const EdgeInsets.all(10),

              child: Padding(
                padding: const EdgeInsets.all(10),

                child: Column(
                  children: [

                    InkWell(
                      onTap: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailPage(movie: movie),
                          ),
                        );

                      },

                      child: Row(
                        children: [

                          Image.network(
                            movie.imgUrl,
                            width: 80,
                          ),

                          const SizedBox(width: 15),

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

                                Text(movie.genre),

                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.orange),
                                    Text("${movie.rating}/10")
                                  ],
                                )

                              ],
                            ),
                          )

                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    Align(
                      alignment: Alignment.centerRight,

                      child: OutlinedButton(

                        style: OutlinedButton.styleFrom(
                          backgroundColor:
                              added[index] ? Colors.blue : Colors.white,

                          side: BorderSide(
                            color: added[index] ? Colors.blue : Colors.black,
                          ),
                        ),

                        onPressed: () {

                          setState(() {
                            added[index] = !added[index];
                          });

                        },

                        child: const Text("Add to List"),
                      ),
                    )

                  ],
                ),
              ),
            );

          },
        ),
      ),
    );
  }
}