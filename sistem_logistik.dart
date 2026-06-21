import 'dart:collection';
import 'dart:io';
import 'main.dart';

class SistemLogistik {
  // STRUKTUR DATA LIST
  static List<LogistikPanen> daftarPanen = [];

  // STRUKTUR DATA QUEUE
  static Queue<String> antrianDistribusi = 
  Queue<String>();

  // STRUKTUR DATA STACK
  static List<String> riwayatAktivitas = [];

  static void tambahPanen(LogistikPanen data) {
    daftarPanen.add(data);

    riwayatAktivitas.add(
      "Input ${data.komoditas} oleh ${data.namaPetani}"
    );
  }

  // SEARCHING (LINIER SEARCH = memeriksa data didlm list)
  static void cariPanen(String komoditas) {
    bool ditemukan = false;

    for (var data in daftarPanen) {
      if (data.komoditas.toLowerCase() ==
          komoditas.toLowerCase()) {
        print("\nData Ditemukan:");
        data.cetakNota();
        ditemukan = true;
      }
    }

    if (!ditemukan) {
      print("Data tidak ditemukan.");
    }
  }
  static Future<void> prosesPenyimpanan() async {
    print("\nPESANAN DISTRIBUSI");

    stdout.write("Memproses penyimpanan...");
    await Future.delayed(Duration(seconds: 1));
    print(" SELESAI");

    stdout.write("Status Logistik...");
    await Future.delayed(Duration(seconds: 1));
    print(" TERCATAT");

    print("\nData berhasil disimpan.");
  }
}