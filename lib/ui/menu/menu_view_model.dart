import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  MenuViewModel({MenuRepository repository = const MenuRepository()})
      : _menu = repository.getMenu();

  static const semua = 'Semua';

  final List<MenuItem> _menu;
  final Map<String, int> _pesanan = {};
  String _kategori = semua;
  String? _idTerpilih;
  int _nomorPesanan = 204;

  String get kategoriTerpilih => _kategori;
  int get nomorPesanan => _nomorPesanan;

  List<String> get daftarKategori =>
      [semua, ...{for (final item in _menu) item.kategori}];

  List<MenuItem> get menuTersaring => _kategori == semua
      ? _menu
      : _menu.where((item) => item.kategori == _kategori).toList();

  MenuItem get menuAktif => menuTersaring.firstWhere(
        (item) => item.id == _idTerpilih,
        orElse: () => menuTersaring.first,
      );

  List<({MenuItem item, int jumlah})> get daftarPesanan => [
        for (final item in _menu)
          if (_pesanan.containsKey(item.id))
            (item: item, jumlah: _pesanan[item.id]!),
      ];

  int get jumlahPesanan =>
      _pesanan.values.fold(0, (total, jumlah) => total + jumlah);

  int get totalHarga => daftarPesanan.fold(
        0,
        (total, baris) => total + baris.item.harga * baris.jumlah,
      );

  void pilihKategori(String kategori) {
    _kategori = kategori;
    notifyListeners();
  }

  void pilihMenu(MenuItem item) {
    _idTerpilih = item.id;
    notifyListeners();
  }

  void tambah(MenuItem item) {
    _pesanan[item.id] = (_pesanan[item.id] ?? 0) + 1;
    notifyListeners();
  }

  void kurangi(MenuItem item) {
    final jumlah = _pesanan[item.id];
    if (jumlah == null) return;
    if (jumlah > 1) {
      _pesanan[item.id] = jumlah - 1;
    } else {
      _pesanan.remove(item.id);
    }
    notifyListeners();
  }

  void kirimPesanan() {
    _pesanan.clear();
    _nomorPesanan++;
    notifyListeners();
  }
}
