class LogistikPanen {
  // ENCAPSULATION
  String _namaPetani;
  String _noHp;
  String _komoditas;
  double _berat;
  String _grade;
  String _gudang;
  String statusVerifikasi;

  // CONSTRUCTOR
  LogistikPanen({
    required String namaPetani,
    required String noHp,
    required String komoditas,
    required double berat,
    required String grade,
    required String gudang,
    this.statusVerifikasi = "MENUNGGU VALIDASI",
  })  : _namaPetani = namaPetani,
        _noHp = noHp,
        _komoditas = komoditas,
        _berat = berat,
        _grade = grade,
        _gudang = gudang;

  // Getter
  String get namaPetani => _namaPetani;
  String get noHp => _noHp;
  String get komoditas => _komoditas;
  double get berat => _berat;
  String get grade => _grade;
  String get gudang => _gudang;

  void cetakNota() {
    print("\n________ NOTA LOGISTIK __________");
    print("Nama Petani : $_namaPetani");
    print("No HP       : $_noHp");
    print("Komoditas   : $_komoditas");
    print("Berat       : $_berat Kg");
    print("Grade       : $_grade");
    print("Gudang      : $_gudang");
    print("Status      : $statusVerifikasi");
    print("___________________________________");
  }
}

// INHERITANCE
class Pengguna {
  String nama;
  Pengguna(this.nama);
  
  void login() {
    print("$nama berhasil login.");
  }
}
class Petani extends Pengguna {
  Petani(String nama) : super(nama);

  void inputData() {
    print("$nama menginput hasil panen.");
  }
}

// POLYMORPHISM
class Laporan {
  void cetak() {
    print("Mencetak laporan.");
  }
}
class LaporanPanen extends Laporan {
  @override
  void cetak() {
    print("Mencetak laporan hasil panen Desa Watukebo.");
  }
}