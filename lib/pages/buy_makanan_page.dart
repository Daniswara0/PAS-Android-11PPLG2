import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/buy_makanan_controller.dart';
import '../components/my_button.dart';
import '../components/my_textfield.dart';


class BuyMakananPage extends StatelessWidget {
   BuyMakananPage({super.key});

  final controller = Get.put(BuyMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.makanan.namaMakanan),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [ 
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [ 
                    Center(
                      child: Image.network(
                        controller.makanan.gambarMakanan,
                        width: 180,
                        height: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 180,
                          height: 180,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                    ), const SizedBox(height: 16),
                    const SizedBox(height: 16), 
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            controller.makanan.namaMakanan,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8), 
                    Text(
                      'Rp ${controller.makanan.hargaMakanan}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 12), 
            Card(
              elevation: 2.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Deskripsi Menu',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      controller.makanan.deskripsiMakanan, 
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        height: 1.4,  
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Text(
              "Jumlah Pembelian:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            MyTextField(
              controller: controller.txtJumlah,
              hintText: 'Masukkan jumlah (contoh: 2)',
            ),
            const SizedBox(height: 5),
            MyButton(
              text: "Bayar", 
              onPressed: controller.bayar,
              ),
              const SizedBox(height: 24),
              Obx(() => controller.isCalculated.value
                ? Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Rincian Pembayaran",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const Divider(),
                        Text("Subtotal : Rp ${controller.subtotal.value.toStringAsFixed(0)}",
                            style: const TextStyle(fontSize: 15)),
                        const SizedBox(height: 6),
                        Text("PPN (5%) : Rp ${controller.ppn.value.toStringAsFixed(0)}",
                            style: const TextStyle(fontSize: 15)),
                        const SizedBox(height: 6),
                        const Divider(),
                        Text(
                          "Total Bayar : Rp ${controller.totalBayar.value.toStringAsFixed(0)}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}