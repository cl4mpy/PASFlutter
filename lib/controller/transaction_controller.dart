import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionController extends GetxController {
  late String namaProduk;
  late String harga;
  late String description;
  late Image productImage;
  late String reviews;
  late String rating;
  late String seller;

  late TextEditingController txtJml;
  late TextEditingController txtHarga;

  @override
  void onInit() {
    super.onInit();

    txtJml = TextEditingController();
    txtHarga = TextEditingController();

    final arguments = Get.arguments;

    namaProduk = arguments['name'];
    harga = arguments['harga'];
    description = arguments['description'];
    productImage = arguments['img'];
    reviews = arguments['reviews'];
    rating = arguments['rating'];
    seller = arguments['seller'];
  }

  void Hitung() {
    int jumlah = int.tryParse(txtJml.text) ?? 0;

    if (jumlah <= 0) {
      Get.snackbar("Peringatan", "Masukkan jumlah makanan terlebih dahulu!");
      return;
    }

    // Mengubah harga menjadi angka
    double hargaMakanan =
        double.tryParse(harga.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

    // Perhitungan transaksi
    double subtotal = hargaMakanan * jumlah;
    double ppn = subtotal * 0.05;
    double totalBayar = subtotal + ppn;

    // Dialog pembayaran
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon pembayaran
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4FF),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.receipt_long_rounded,
                  size: 34,
                  color: Color(0xFF4F6BFF),
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                "Konfirmasi Pembelian",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF18181B),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Periksa kembali rincian pesananmu",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Color(0xFF90909A)),
              ),

              const SizedBox(height: 25),

              // Informasi makanan
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7FB),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    rincian("Nama Makanan", namaProduk),
                    rincian(
                      "Harga Satuan",
                      "Rp ${hargaMakanan.toStringAsFixed(0)}",
                    ),
                    rincian("Jumlah Pesanan", "$jumlah Porsi"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Rincian pembayaran
              rincian("Subtotal", "Rp ${subtotal.toStringAsFixed(0)}"),

              const SizedBox(height: 10),

              rincian("PPN (5%)", "Rp ${ppn.toStringAsFixed(0)}"),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(color: Color(0xFFE5E7EB)),
              ),

              // Total pembayaran
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Pembayaran",
                      style: TextStyle(fontSize: 13, color: Color(0xFF71717A)),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "Rp ${totalBayar.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4F6BFF),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Tombol konfirmasi
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();

                    Get.snackbar(
                      "Transaksi Berhasil",
                      "Pembelian $namaProduk berhasil dikonfirmasi!",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: const Color(0xFFE8F8EE),
                      colorText: const Color(0xFF16834A),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F6BFF),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Konfirmasi Pembayaran",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              TextButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text(
                  "Kembali",
                  style: TextStyle(
                    color: Color(0xFF90909A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget rincian(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    txtJml.dispose();
    txtHarga.dispose();
    super.onClose();
  }
}
