// File: bin/program.dart

import 'dart:io';
import 'package:tanimakmur/main.dart';
import 'package:tanimakmur/sistem_logistik.dart';

void main() async {
  print("      SISTEM INFORMASI LOGISTIK HASIL PANEN       ");
  print("               DESA WATUKEBO                ");
  // INPUT DATA PETANI
  print("\n DATA PETANI & KOMODITAS ");
  stdout.write("Nama Petani     : ");
  String namaPetani = stdin.readLineSync() ?? "-";

  stdout.write("Nomor HP        : ");
  String noHp = stdin.readLineSync() ?? "-";

  // INHERITANCE
  Petani petani = Petani(namaPetani);
  petani.login();
  petani.inputData();

  // PILIH KOMODITAS
  print("\nPILIH KOMODITAS HASIL PANEN:");
  print("1. Padi");
  print("2. Jagung");
  print("3. Cabai");

  stdout.write("Pilih (1-3): ");
  String pilihanKomoditas = stdin.readLineSync() ?? "1";

  String komoditas = "Padi";

  if (pilihanKomoditas == "2") {
    komoditas = "Jagung";
  } else if (pilihanKomoditas == "3") {
    komoditas = "Cabai";
  }

  // DETAIL LOGISTIK
  print("\n DETAIL LOGISTIK ");

  stdout.write("Berat Hasil Panen (Kg) : ");
  double berat =
      double.tryParse(stdin.readLineSync() ?? "0") ?? 0.0;

  print("\nPILIH KUALITAS / GRADE:");
  print("1. Grade A");
  print("2. Grade B");
  print("3. Grade C");

  stdout.write("Pilih (1-3): ");
  String pilihanGrade = stdin.readLineSync() ?? "2";

  String grade = "Grade B";

  if (pilihanGrade == "1") {
    grade = "Grade A";
  } else if (pilihanGrade == "3") {
    grade = "Grade C";
  }

  print("\nPILIH GUDANG PENYIMPANAN:");
  print("1. Gudang Pusat Watukebo");
  print("2. Cold Storage");

  stdout.write("Pilih (1-2): ");

  String gudang =
      (stdin.readLineSync() == "2")
          ? "Cold Storage"
          : "Gudang Pusat Watukebo";

  // CONSTRUCTOR
  LogistikPanen logistik = LogistikPanen(
    namaPetani: namaPetani,
    noHp: noHp,
    komoditas: komoditas,
    berat: berat,
    grade: grade,
    gudang: gudang,
  );

  // LIST
  SistemLogistik.tambahPanen(logistik);

  // QUEUE
  SistemLogistik.antrianDistribusi.add(
    logistik.komoditas,
  );

  print("\nTekan Enter untuk melanjutkan...");
  stdin.readLineSync();

  // VERIFIKASI
  print("  VERIFIKASI LOGISTIK ");

  print(
    "Status Kelayakan : ${logistik.statusVerifikasi}",
  );

  print("1. Setujui & Masuk Gudang");
  print("2. Tolak");

  stdout.write("Pilih (1/2): ");

  String tindakan = stdin.readLineSync() ?? "1";

  logistik.statusVerifikasi =
      (tindakan == "1")
          ? "DITERIMA DI GUDANG"
          : "DITOLAK / DIKEMBALIKAN";

  await SistemLogistik.prosesPenyimpanan();

  print("\nTekan Enter untuk melihat Nota...");
  stdin.readLineSync();

  // OUTPUT NOTA
  logistik.cetakNota();

  // SEARCHING
  print("\n PENCARIAN DATA ");
  SistemLogistik.cariPanen(
    logistik.komoditas,
  );

  // POLYMORPHISM
  print("\n LAPORAN ");

  Laporan laporan = LaporanPanen();
  laporan.cetak();

  // QUEUE
  print("\n ANTRIAN DISTRIBUSI ");

  while (SistemLogistik
      .antrianDistribusi
      .isNotEmpty) {
    print(
      "Dikirim : ${SistemLogistik.antrianDistribusi.removeFirst()}",
    );
  }

  // STACK
  print("\n RIWAYAT AKTIVITAS ");

  while (SistemLogistik
      .riwayatAktivitas
      .isNotEmpty) {
    print(
      SistemLogistik.riwayatAktivitas.removeLast(),
    );
  }

  // FEEDBACK
  print("\n REVIEW LAYANAN GUDANG ");

  stdout.write("Berikan Rating Sistem (1-5): ");
  String rating =
      stdin.readLineSync() ?? "-";

  stdout.write("Catatan/Komentar : ");
  String komentar =
      stdin.readLineSync() ?? "-";

  print("\nRating : $rating");
  print("Komentar : $komentar");

  print(
    "\nDATA BERHASIL DISIMPAN KE SISTEM ECOSYSTEM PANEN.",
  );
}