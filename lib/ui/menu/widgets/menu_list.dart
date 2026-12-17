import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/tampilan.dart';

class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.header,
    required this.items,
    required this.onTap,
    required this.onTambah,
  });

  final Widget header;
  final List<MenuItem> items;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onTambah;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: header,
          );
        }
        final item = items[index - 1];
        return KartuPutih(
          margin: const EdgeInsets.only(bottom: 12),
          onTap: () => onTap(item),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  height: 72,
                  child: MenuVisual(kategori: item.kategori),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.kategori,
                        style:
                            theme.textTheme.labelSmall?.copyWith(color: coklat),
                      ),
                      Text(
                        item.nama,
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        formatRupiah(item.harga),
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: coklat,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.deskripsi,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          onPressed: () => onTambah(item),
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                          ),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Tambah'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
