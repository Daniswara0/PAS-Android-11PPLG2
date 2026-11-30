import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/list_makanan_model.dart ';

class BuyMakananController extends GetxController {
  late ListMakananModel makanan;
  TextEditingController txtJumlah = TextEditingController();
  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var totalBayar = 0.0.obs;
  var isCalculated = false.obs;

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null && Get.arguments is ListMakananModel) {
      makanan = Get.arguments;
    } else {
      print("Warning: Data makanan tidak ditemukan di Get.arguments!");
    }
  }

  void bayar() {
    if (txtJumlah.text.isEmpty) {
      Get.snackbar("Peringatan", "Masukkan jumlah makanan yang ingin dibeli!");
      return;
    }

    double jumlah = double.tryParse(txtJumlah.text) ?? 0;

    if (jumlah <= 0) {
      Get.snackbar("Peringatan", "Jumlah beli minimal 1!");
      return;
    }
    
    subtotal.value = makanan.hargaMakanan * jumlah;
    ppn.value = subtotal.value * 0.05;
    totalBayar.value = subtotal.value + ppn.value;
    isCalculated.value = true;

    Get.snackbar("Berhasil", "Rincian pembayaran berhasil dihitung!");
  }
}
