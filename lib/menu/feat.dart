import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_fluttah/controller/team_controller.dart';

class Feat extends StatelessWidget {
  const Feat({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TeamController());

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7FB),
        title: const Text('Premier League Teams'),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.listTeam.isEmpty) {
          return const Center(
            child: Text("Tidak ada data klub."),
          );
        }

        return ListView.builder(
          itemCount: controller.listTeam.length,
          padding: const EdgeInsets.all(12),

          itemBuilder: (context, index) {
            final team = controller.listTeam[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Row(
                children: [
                  // Logo Klub
                  Image.network(
                    team.strBadge,
                    width: 65,
                    height: 65,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        width: 65,
                        height: 65,
                        child: Icon(
                          Icons.image_not_supported,
                          size: 35,
                        ),
                      );
                    },
                  ),

                  const SizedBox(width: 15),

                  // Nama Klub dan Stadion
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team.strTeam,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          team.strStadium,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}