import 'package:flutter/material.dart';
import 'package:projectclub/pembayarantunai.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar bagian atas
      appBar: AppBar(
        title: const Text(
          "Pembayaran",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
        child: Column(
          children: [
            Container(
              width: double.infinity, // memenuhi lebar layar
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), // sudut membulat
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(14), // jarak dalam card
              child: Column(
                children: [
                  Row(
                    children: [
                      // Icon lingkaran
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue[50],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.receipt_long_rounded,
                            color: Colors.blue,
                            size: 40,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Teks Total Tagihan
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Total Tagihan",
                            style: TextStyle(color: Colors.grey[400]),
                          ),
                          const Text(
                            "Rp. 450.000",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Baris Nama Pengguna
                  Row(
                    children: const [
                      Text(
                        "Nama Pengguna",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Spacer(), // dorong text ke kanan
                      Text(
                        "Ticket Dewasa - VIP",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Baris Tanggal
                  Row(
                    children: const [
                      Text(
                        "Tanggal",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      Spacer(),
                      Text(
                        "4 Desember 2025",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Judul "Pilih Metode Pembayaran"
            Row(
              children: const [
                Text(
                  "Pilih Metode Pembayaran",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PopupTunaiPage(),
                    ),
                  );

                  print("Tunai Dipilih");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF2F2F2),
                  foregroundColor: Colors.black87,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.money, color: Colors.green, size: 30),
                    SizedBox(width: 16),
                    Text(
                      "Tunai (Cash)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 20),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20), // jarak dalam
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: const [
                  Icon(
                    Icons.card_giftcard,
                    color: Color.fromARGB(255, 12, 28, 42),
                    size: 30,
                  ),
                  SizedBox(width: 16),
                  Text(
                    "Kartu (Kredit)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  Icon(Icons.settings_input_component_sharp),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20), // jarak dalam
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: const [
                  Icon(
                    Icons.qr_code_scanner_outlined,
                    color: Color.fromARGB(255, 202, 227, 203),
                    size: 30,
                  ),
                  SizedBox(width: 16),
                  Text(
                    "Tunai (Cash)",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),

                  Icon(Icons.account_circle_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
