import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/tampilan.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) {
          final pesanan = viewModel.daftarPesanan;
          final duaKolom = constraints.maxWidth >= 640;
          final ringkasan = _Ringkasan(viewModel: viewModel);

          final header = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeaderKantin(
                judul: 'Pesanan Saya',
                subjudul: duaKolom
                    ? 'Periksa porsi dan total harga sebelum dikirim ke loket'
                    : 'Ambil di Loket Kantin Sehat',
                lencana: Lencana(
                  teks: 'ORD-${viewModel.nomorPesanan}',
                  latar: const Color(0xFFF3E2D3),
                  warnaTeks: coklat,
                ),
              ),
              const SizedBox(height: 16),
              if (pesanan.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Belum ada pesanan. Tambahkan dari halaman Menu.',
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          );

          final daftar = ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 1 + pesanan.length + (duaKolom ? 0 : 1),
            itemBuilder: (context, index) {
              if (index == 0) return header;
              if (index <= pesanan.length) {
                final baris = pesanan[index - 1];
                return _BarisPesanan(
                  item: baris.item,
                  jumlah: baris.jumlah,
                  onTambah: () => viewModel.tambah(baris.item),
                  onKurangi: () => viewModel.kurangi(baris.item),
                );
              }
              return ringkasan;
            },
          );

          if (!duaKolom) return daftar;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: daftar),
              SizedBox(
                width: (constraints.maxWidth * 0.36).clamp(280.0, 400.0).toDouble(),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
                  child: ringkasan,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Ringkasan extends StatelessWidget {
  const _Ringkasan({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return KartuPutih(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Ringkasan Pembayaran',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            _Baris('Total Item', '${viewModel.jumlahPesanan} porsi'),
            const SizedBox(height: 6),
            const _Baris('Biaya Layanan Kantin', 'Gratis'),
            const Divider(height: 24),
            _Baris('Total Harga', formatRupiah(viewModel.totalHarga),
                tebal: true),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: viewModel.jumlahPesanan == 0
                  ? null
                  : () {
                      viewModel.kirimPesanan();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pesanan terkirim ke kantin'),
                        ),
                      );
                    },
              child: const Text('Pesan Sekarang'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris(this.label, this.nilai, {this.tebal = false});

  final String label;
  final String nilai;
  final bool tebal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gaya = tebal
        ? theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)
        : theme.textTheme.bodySmall;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: gaya)),
        const SizedBox(width: 8),
        Flexible(child: Text(nilai, textAlign: TextAlign.end, style: gaya)),
      ],
    );
  }
}

class _BarisPesanan extends StatelessWidget {
  const _BarisPesanan({
    required this.item,
    required this.jumlah,
    required this.onTambah,
    required this.onKurangi,
  });

  final MenuItem item;
  final int jumlah;
  final VoidCallback onTambah;
  final VoidCallback onKurangi;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return KartuPutih(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: MenuVisual(kategori: item.kategori),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    item.nama,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${formatRupiah(item.harga)} / porsi',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7ECE0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Kurangi ${item.nama}',
                              visualDensity: VisualDensity.compact,
                              onPressed: onKurangi,
                              icon: const Icon(Icons.remove, size: 18),
                            ),
                            Text(
                              '$jumlah',
                              style: theme.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            IconButton(
                              tooltip: 'Tambah ${item.nama}',
                              visualDensity: VisualDensity.compact,
                              onPressed: onTambah,
                              icon: const Icon(Icons.add, size: 18),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        formatRupiah(item.harga * jumlah),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
