import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:pas_fluttah/component/my_textfield.dart';
import 'package:pas_fluttah/controller/transaction_controller.dart';

class TransactionPage extends StatelessWidget {
  TransactionPage({super.key});

  final controller = Get.put(TransactionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7FB),
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: 86,

        leading: Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: Color(0xFF18181B),
              ),
            ),
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.favorite_border_rounded,
                  color: Color(0xFF18181B),
                ),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(45, 35, 45, 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 1000,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: controller.productImage,
            ),

            const SizedBox(height: 38),

            Text(
              controller.namaProduk,
              style: const TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w700,
                color: Color(0xFF18181B),
                height: 1.2,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              controller.harga,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4F6BFF),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4D6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 18,
                        color: Color(0xFFFFB800),
                      ),

                      const SizedBox(width: 5),

                      Text(
                        controller.rating,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF7A5B00),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                Text(
                  controller.reviews,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF71717A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              "Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF18181B),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              controller.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xFF71717A),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              "Jumlah Pesanan",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF18181B),
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                children: [
                  // Icon makanan
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F4FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Color(0xFF4F6BFF),
                      size: 22,
                    ),
                  ),

                  const SizedBox(width: 14),

                  // Input jumlah
                  Expanded(
                    child: TextField(
                      controller: controller.txtJml,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF18181B),
                      ),
                      decoration: const InputDecoration(
                        hintText: "Jumlah",
                        hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFA1A1AA),
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Tombol minus
                  IconButton(
                    onPressed: () {
                      int jumlah = int.tryParse(controller.txtJml.text) ?? 0;

                      if (jumlah > 1) {
                        controller.txtJml.text = (jumlah - 1).toString();
                      }
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F4FF),
                      foregroundColor: const Color(0xFF4F6BFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.remove_rounded, size: 20),
                  ),

                  const SizedBox(width: 6),

                  // Tombol plus
                  IconButton(
                    onPressed: () {
                      int jumlah = int.tryParse(controller.txtJml.text) ?? 0;
                      controller.txtJml.text = (jumlah + 1).toString();
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF4F6BFF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 20),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 380),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  controller.Hitung();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F6BFF),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Buy Now",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
