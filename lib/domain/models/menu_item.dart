class MenuItem {
  const MenuItem({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
  });

  final String id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
}

String formatRupiah(int nilai) {
  final angka = nilai.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '.',
      );
  return 'Rp $angka';
}
