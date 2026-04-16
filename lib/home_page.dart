import 'package:flutter/material.dart';
import 'package:projectclub/payment_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "TICKETING APP",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.separated(
          itemCount: 5,
          separatorBuilder: (context, index) {
            return SizedBox(height: 15);
          },
          itemBuilder: (context, index) {
            return Container(
              width: double.infinity,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ticket untuk Dewasa",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Reguler",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "RP.450.000",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PaymentPage(),
                            ),
                          );
                        },
                        child: Center(
                          child: Row(
                            children: [
                              Icon(
                                Icons.shopping_cart_checkout,
                                color: Colors.white,
                                size: 24,
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Beli",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}


// SizedBox(
//   width: double.infinity,
//   child: ElevatedButton(
//     onPressed: () {
//       print("Kartu Kredit dipilih");
//     },
//     style: ElevatedButton.styleFrom(
//       backgroundColor: const Color(0xFFF2F2F2), // abu muda
//       foregroundColor: Colors.black87, // warna text & icon
//       elevation: 0, // hilangkan shadow tombol default
//       padding: const EdgeInsets.symmetric(
//         horizontal: 20,
//         vertical: 18,
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//     ),
//     child: Row(
//       children: const [
//         Icon(Icons.credit_card, size: 28),
//         SizedBox(width: 16),
//         Text(
//           "Kartu (Kredit)",
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         Spacer(),
//         Icon(Icons.tune, size: 24),
//       ],
//     ),
//   ),
// )