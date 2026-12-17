import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';
import 'package:nusa_kantin/ui/menu/menu_view_model.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_grid.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_list.dart';

void aturLayar(WidgetTester tester, Size ukuran, {double skalaTeks = 1}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = ukuran;
  tester.platformDispatcher.textScaleFactorTestValue = skalaTeks;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}

void main() {
  test('batas compact, medium, dan expanded', () {
    expect(WindowSize.fromWidth(599), WindowSize.compact);
    expect(WindowSize.fromWidth(600), WindowSize.medium);
    expect(WindowSize.fromWidth(839), WindowSize.medium);
    expect(WindowSize.fromWidth(840), WindowSize.expanded);
  });

  testWidgets('HP: NavigationBar dan daftar menu', (tester) async {
    aturLayar(tester, const Size(390, 844));
    final viewModel = MenuViewModel();
    await tester.pumpWidget(NusaKantinApp(viewModel: viewModel));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(MenuList), findsOneWidget);
    expect(find.byType(MenuGrid), findsNothing);
    expect(find.byType(MenuDetail), findsNothing);

    await tester.tap(find.text('Nasi Merah Ayam Panggang'));
    await tester.pumpAndSettle();
    expect(find.byType(MenuDetail), findsOneWidget);

    await tester.tap(find.text('Tambah ke Pesanan'));
    await tester.pumpAndSettle();
    expect(viewModel.totalHarga, 18000);
  });

  testWidgets('Tablet: NavigationRail, grid, dan panel detail', (tester) async {
    aturLayar(tester, const Size(1280, 800));
    await tester.pumpWidget(const NusaKantinApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(MenuGrid), findsOneWidget);
    expect(find.byType(MenuList), findsNothing);
    expect(find.byType(MenuDetail), findsOneWidget);

    final grid = tester.widget<SliverGrid>(find.byType(SliverGrid));
    expect(grid.gridDelegate, isA<SliverGridDelegateWithMaxCrossAxisExtent>());

    await tester.tap(find.text('Es Teh Manis'));
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(MenuDetail),
        matching: find.text('Es Teh Manis'),
      ),
      findsOneWidget,
    );
  });

  const ukuranUji = {
    'HP kecil portrait': Size(360, 640),
    'HP kecil landscape': Size(568, 320),
    'HP landscape': Size(844, 390),
    'medium': Size(600, 960),
    'expanded': Size(840, 600),
    'tablet': Size(1280, 800),
  };

  for (final MapEntry(key: nama, value: ukuran) in ukuranUji.entries) {
    testWidgets('tanpa overflow pada teks 200%: $nama', (tester) async {
      aturLayar(tester, ukuran, skalaTeks: 2);
      final viewModel = MenuViewModel();
      for (final item in viewModel.menuTersaring) {
        viewModel.tambah(item);
      }
      await tester.pumpWidget(NusaKantinApp(viewModel: viewModel));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final tabPesanan = find.byIcon(Icons.receipt_long_outlined);
      await tester.ensureVisible(tabPesanan);
      await tester.tap(tabPesanan);
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Total Harga'),
        400,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
        maxScrolls: 200,
      );
      await tester.pumpAndSettle();
      expect(find.text('Total Harga'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
