import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'detail_film_page.dart';
import 'add_film_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // FIX PATH ASSET
  String getImagePath(String thumbnail) {

    // kalau sudah ada assets/images/
    if (thumbnail.startsWith('assets/images/')) {
      return thumbnail;
    }

    // kalau hanya nama file
    return 'assets/images/$thumbnail';
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF070716),

      body: Stack(
        children: [

          Column(
            children: [

              // HEADER
              Container(
                height: 120,
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: Color(0xFF20206E),

                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(55),
                  ),
                ),

                child: const Center(
                  child: Text(
                    'Ifilm',

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // FIREBASE DATA
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12),

                  child: StreamBuilder<QuerySnapshot>(

                    stream: FirebaseFirestore.instance
                        .collection('films')
                        .snapshots(),

                    builder: (context, snapshot) {

                      // LOADING
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {

                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      // ERROR
                      if (snapshot.hasError) {

                        return const Center(
                          child: Text(
                            'Terjadi error',

                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        );
                      }

                      final films = snapshot.data!.docs;

                      // DATA KOSONG
                      if (films.isEmpty) {

                        return const Center(
                          child: Text(
                            'Belum ada data film',

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        );
                      }

                      // GRID FILM
                      return GridView.builder(

                        itemCount: films.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.68,
                        ),

                        itemBuilder: (context, index) {

                          final film = films[index];

                          final data =
                              film.data() as Map<String, dynamic>;

                          final nama =
                              data['nama'] ?? '';

                          final deskripsi =
                              data['deskripsi'] ?? '';

                          final thumbnail =
                              data['thumbnail'] ?? '';

                          // FIX PATH
                          final imagePath =
                              getImagePath(thumbnail);

                          return GestureDetector(

                            onTap: () {

                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailFilmPage(

                                    nama: nama,
                                    deskripsi: deskripsi,
                                    imagePath: imagePath,
                                  ),
                                ),
                              );
                            },

                            child: ClipRRect(

                              borderRadius:
                                  BorderRadius.circular(18),

                              child: Stack(
                                children: [

                                  // GAMBAR
                                  Positioned.fill(
                                    child: Image.asset(

                                      imagePath,

                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (context,
                                              error,
                                              stackTrace) {

                                        return Container(
                                          color: const Color(
                                              0xFFD9D9D9),

                                          child: const Icon(
                                            Icons.broken_image,
                                            size: 50,
                                            color:
                                                Colors.black54,
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  // NAMA FILM
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,

                                    child: Container(
                                      padding:
                                          const EdgeInsets.all(
                                              10),

                                      color: Colors.black54,

                                      child: Text(
                                        nama,

                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight:
                                              FontWeight.bold,

                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),

              // BOTTOM BAR
              Container(
                height: 82,
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: Color(0xFF20206E),

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                ),
              ),
            ],
          ),

          // BUTTON HOME
          Positioned(
            bottom: 45,
            left: 65,

            child: _BottomCircleButton(
              icon: Icons.home,

              onTap: () {},
            ),
          ),

          // BUTTON ADD
          Positioned(
            bottom: 45,
            right: 65,

            child: _BottomCircleButton(
              icon: Icons.add,

              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) =>
                        const AddFilmPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// BUTTON BAWAH
class _BottomCircleButton extends StatelessWidget {

  final IconData icon;
  final VoidCallback onTap;

  const _BottomCircleButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return CircleAvatar(
      radius: 40,

      backgroundColor:
          const Color(0xFF2337A4),

      child: IconButton(

        icon: Icon(
          icon,
          color: Colors.white,
          size: 32,
        ),

        onPressed: onTap,
      ),
    );
  }
}