import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';
import '../core/tampilan.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  void _bukaDetail(BuildContext context, MenuItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => SafeArea(
        child: MenuDetail(
          item: item,
          onTambah: () {
            viewModel.tambah(item);
            Navigator.of(sheetContext).pop();
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context, {required bool compact}) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeaderKantin(
          judul: 'NusaKantin',
          subjudul: compact
              ? 'Kantin Sehat Kampus'
              : 'Kantin Sehat Kampus · Pilih menu untuk melihat detail',
          logo: compact,
          lencana: const Lencana(
            teks: 'Buka 07.00–17.00',
            ikon: Icons.schedule,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                'Kategori Menu',
                style: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${viewModel.menuTersaring.length} menu',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final kategori in viewModel.daftarKategori)
              ChoiceChip(
                label: Text(kategori),
                selected: kategori == viewModel.kategoriTerpilih,
                selectedColor: coklat,
                backgroundColor: Colors.white,
                checkmarkColor: Colors.white,
                side: const BorderSide(color: garisKartu),
                labelStyle: TextStyle(
                  color: kategori == viewModel.kategoriTerpilih
                      ? Colors.white
                      : null,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => viewModel.pilihKategori(kategori),
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final compact = WindowSize.of(context) == WindowSize.compact;

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final header = _header(context, compact: compact);

        if (compact) {
          return MenuList(
            header: header,
            items: viewModel.menuTersaring,
            onTap: (item) => _bukaDetail(context, item),
            onTambah: viewModel.tambah,
          );
        }

        final aktif = viewModel.menuAktif;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: MenuGrid(
                header: header,
                items: viewModel.menuTersaring,
                idTerpilih: aktif.id,
                onTap: viewModel.pilihMenu,
              ),
            ),
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: KartuPutih(
                    child: MenuDetail(
                      item: aktif,
                      onTambah: () => viewModel.tambah(aktif),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
