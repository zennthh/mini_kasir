import 'package:mini_kasir/models/exceptions.dart';

import 'models/models.dart';
import 'package:intl/intl.dart';

void main() {

  final rupiah = NumberFormat.currency(
      locale: 'id_ID', symbol: 'Rp', decimalDigits: 0
  );

  final produkMakanan = ProdukMakanan('Mkn002', 'Nasi Kebuli', 20000, 3, 200);
  final produkMinuman = ProdukMinuman('Mnm001', 'Es Teler', 8000, 100, true);

  print('${produkMakanan.nama}: ${rupiah.format(produkMakanan.harga)}');

  produkMakanan.diskon = 20;
  produkMakanan.hitungHargaDiskon(20000);

  produkMinuman.diskon = 20;
  produkMinuman.hitungHargaDiskon(8000);

  // final cetak = produk.cetakStruk();
  final cetakMakanan = produkMakanan.cetakStruk();
  final cetakMinuman = produkMinuman.cetakStruk();

  final transaksi = Keranjang();
  transaksi.tambah(produkMakanan, jumlah: 1);
  var sukses = false;

  try {
    final toJson = transaksi.checkout();
    print(toJson.toJSON);
    sukses = true;
  } on StokTidakCukupExcepton catch (err) {
    print('gagal: ${err.pesan}');
  } finally {
    if(sukses) {
      print('Checkout anda berhasil');
    } else {
      print('Checkout anda gagal');
    }
  }
}

