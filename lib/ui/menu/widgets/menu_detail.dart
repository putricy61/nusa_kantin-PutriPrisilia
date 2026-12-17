import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/tampilan.dart';

class MenuDetail extends StatelessWidget {
  const MenuDetail({super.key, required this.item, required this.onTambah});

  final MenuItem item;
  final VoidCallback onTambah;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final tinggiFoto =
            ((constraints.maxWidth - 32) * 0.7).clamp(120.0, 220.0).toDouble();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: tinggiFoto,
                child: MenuVisual(kategori: item.kategori, radius: 14),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Lencana(teks: item.kategori),
                  Text(
                    formatRupiah(item.harga),
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.nama,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(item.deskripsi),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onTambah,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Tambah ke Pesanan'),
              ),
            ],
          ),
        );
      },
    );
  }
}
