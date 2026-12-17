import 'package:flutter/material.dart';

import 'ui/core/tampilan.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() => runApp(const NusaKantinApp());

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key, this.viewModel});

  final MenuViewModel? viewModel;

  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  late final MenuViewModel _viewModel = widget.viewModel ?? MenuViewModel();

  @override
  void dispose() {
    if (widget.viewModel == null) _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: coklat)
            .copyWith(primary: coklat, onPrimary: Colors.white),
        scaffoldBackgroundColor: krem,
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: krem,
          indicatorColor: Color(0xFFF3D9BF),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          backgroundColor: krem,
          indicatorColor: Color(0xFFF3D9BF),
        ),
      ),
      home: HomeShell(viewModel: _viewModel),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _pilih(int index) => setState(() => _index = index);

  Widget _ikonPesanan(IconData icon) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) => Badge(
        isLabelVisible: widget.viewModel.jumlahPesanan > 0,
        label: Text('${widget.viewModel.jumlahPesanan}'),
        child: Icon(icon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final compact = WindowSize.of(context) == WindowSize.compact;
    final halaman = _index == 0
        ? MenuScreen(viewModel: widget.viewModel)
        : PesananScreen(viewModel: widget.viewModel);

    return Scaffold(
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!compact) ...[
              LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: NavigationRail(
                        selectedIndex: _index,
                        onDestinationSelected: _pilih,
                        labelType: NavigationRailLabelType.all,
                        leading: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: LogoKantin(),
                        ),
                        destinations: [
                          const NavigationRailDestination(
                            icon: Icon(Icons.restaurant_menu_outlined),
                            selectedIcon: Icon(Icons.restaurant_menu),
                            label: Text('Menu'),
                          ),
                          NavigationRailDestination(
                            icon: _ikonPesanan(Icons.receipt_long_outlined),
                            selectedIcon: _ikonPesanan(Icons.receipt_long),
                            label: const Text('Pesanan'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const VerticalDivider(width: 1),
            ],
            Expanded(child: halaman),
          ],
        ),
      ),
      bottomNavigationBar: compact
          ? NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _pilih,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.restaurant_menu_outlined),
                  selectedIcon: Icon(Icons.restaurant_menu),
                  label: 'Menu',
                ),
                NavigationDestination(
                  icon: _ikonPesanan(Icons.receipt_long_outlined),
                  selectedIcon: _ikonPesanan(Icons.receipt_long),
                  label: 'Pesanan',
                ),
              ],
            )
          : null,
    );
  }
}
