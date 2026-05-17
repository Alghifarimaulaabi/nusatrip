import 'package:flutter/material.dart';
import 'package:pemesanan_tiket/routes/routes.dart';
import '../models/wishlist.dart';

class Destinasipage extends StatefulWidget {
  @override
  _DestinasipageState createState() => _DestinasipageState();
}

class _DestinasipageState extends State<Destinasipage> {
  final List<Map<String, String>> data = [
    {
      "image": "assets/images/kazuha.jpeg",
      "title": "Lembang",
      "price": "Rp 500.000"
    },
    {
      "image": "assets/images/konoha.jpeg",
      "title": "Konoha",
      "price": "Rp 1.450.000"
    },
    {
      "image": "assets/images/swis.jpeg",
      "title": "Switzhterland",
      "price": "Rp 1.200.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
    {
      "image": "assets/images/travel.webp",
      "title": "Bandung",
      "price": "Rp 300.000"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Destinasi"),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        itemCount: data.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 per baris
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.65, // Adjusted to fit button
        ),
        itemBuilder: (context, index) {
          final item = data[index];

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          item["image"]!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 5,
                        right: 5,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              toggleWishlist(item);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isInWishlist(item["title"]!)
                                      ? 'Ditambahkan ke wishlist'
                                      : 'Dihapus dari wishlist'
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isInWishlist(item["title"]!)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  item["title"]!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  item["price"]!,
                  style: TextStyle(color: Colors.green),
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.bookingPage, arguments: item);
                    },
                    child: Text("Pesan Sekarang", style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}