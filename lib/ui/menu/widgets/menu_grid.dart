import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/tampilan.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({
    super.key,
    required this.header,
    required this.items,
    required this.idTerpilih,
    required this.onTap,
  });

  final Widget header;
  final List<MenuItem> items;
  final String idTerpilih;
  final ValueChanged<MenuItem> onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final skala = skalaTeks(context);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(child: header),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200 * math.min(skala, 1.6),
              mainAxisExtent: 136 + 90 * skala,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return KartuPutih(
                terpilih: item.id == idTerpilih,
                onTap: () => onTap(item),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 96,
                        child: MenuVisual(kategori: item.kategori),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const NeverScrollableScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.kategori,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall
                                    ?.copyWith(color: coklat),
                              ),
                              Text(
                                item.nama,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                formatRupiah(item.harga),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
