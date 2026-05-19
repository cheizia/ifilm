import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddFilmPage extends StatefulWidget {
  const AddFilmPage({super.key});

  @override
  State<AddFilmPage> createState() => _AddFilmPageState();
}

class _AddFilmPageState extends State<AddFilmPage> {
  final namaController = TextEditingController();
  final deskripsiController = TextEditingController();
  final thumbnailController = TextEditingController();

  bool isLoading = false;

  Future<void> simpanFilm() async {
    if (namaController.text.isEmpty ||
        deskripsiController.text.isEmpty ||
        thumbnailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua data harus diisi'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance.collection('films').add({
        'nama': namaController.text.trim(),
        'deskripsi': deskripsiController.text.trim(),
        'thumbnail': thumbnailController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Film berhasil disimpan'),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan film: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    deskripsiController.dispose();
    thumbnailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070716),
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: Container(
        height: 82,
        decoration: const BoxDecoration(
          color: Color(0xFF20206E),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 130),
            child: Column(
              children: [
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

                const SizedBox(height: 45),

                Container(
                  width: 375,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 36,
                    vertical: 35,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _InputField(
                        label: 'NAMA :',
                        controller: namaController,
                      ),

                      const SizedBox(height: 25),

                      _InputField(
                        label: 'DESKRIPSI :',
                        controller: deskripsiController,
                        maxLines: 3,
                      ),

                      const SizedBox(height: 25),

                      _InputField(
                        label: 'THUMBNAIL :',
                        controller: thumbnailController,
                        hintText: 'contoh: captain-amerika.jpg',
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Masukkan nama file gambar dari folder assets/images/',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : simpanFilm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF20206E),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : const Text(
                                  'SIMPAN',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 25,
            left: 65,
            child: _BottomCircleButton(
              icon: Icons.home,
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ),

          Positioned(
            bottom: 25,
            right: 65,
            child: _BottomCircleButton(
              icon: Icons.save,
              onTap: isLoading ? () {} : simpanFilm,
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final String? hintText;

  const _InputField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText,
          ),
        ),
      ],
    );
  }
}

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
      backgroundColor: const Color(0xFF2337A4),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 32),
        onPressed: onTap,
      ),
    );
  }
}