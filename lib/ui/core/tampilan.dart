import 'package:flutter/material.dart';

const coklat = Color(0xFF7A4210);
const krem = Color(0xFFFFF5EE);
const garisKartu = Color(0xFFF1E1D2);
const _hijauMuda = Color(0xFFCFF2DB);
const _hijauTua = Color(0xFF1F6B3A);

double skalaTeks(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(14) / 14;

class KartuPutih extends StatelessWidget {
  const KartuPutih({
    super.key,
    required this.child,
    this.onTap,
    this.terpilih = false,
    this.margin = EdgeInsets.zero,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool terpilih;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin,
      elevation: 0,
      color: terpilih ? const Color(0xFFFFF0E2) : Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: terpilih ? coklat : garisKartu,
          width: terpilih ? 1.5 : 1,
        ),
      ),
      child: onTap == null ? child : InkWell(onTap: onTap, child: child),
    );
  }
}

class MenuVisual extends StatelessWidget {
  const MenuVisual({super.key, required this.kategori, this.radius = 12});

  final String kategori;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final (Color a, Color b, IconData ikon) = switch (kategori) {
      'Minuman' => (
          const Color(0xFFB7D88B),
          const Color(0xFF7FAE5A),
          Icons.local_drink,
        ),
      'Camilan' => (
          const Color(0xFFF2C46D),
          const Color(0xFFD9973B),
          Icons.bakery_dining,
        ),
      _ => (
          const Color(0xFFE9A15B),
          const Color(0xFFC96F2D),
          Icons.rice_bowl,
        ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [a, b],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final sisi = box.biggest.shortestSide;
          return Center(
            child: Icon(
              ikon,
              size: sisi.isFinite ? sisi * 0.45 : 32,
              color: Colors.white,
            ),
          );
        },
      ),
    );
  }
}

class LogoKantin extends StatelessWidget {
  const LogoKantin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: coklat,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.restaurant, color: Colors.white, size: 22),
    );
  }
}

class Lencana extends StatelessWidget {
  const Lencana({
    super.key,
    required this.teks,
    this.ikon,
    this.latar = _hijauMuda,
    this.warnaTeks = _hijauTua,
  });

  final String teks;
  final IconData? ikon;
  final Color latar;
  final Color warnaTeks;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (ikon != null) ...[
            Icon(ikon, size: 14, color: warnaTeks),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              teks,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: warnaTeks,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class HeaderKantin extends StatelessWidget {
  const HeaderKantin({
    super.key,
    required this.judul,
    required this.subjudul,
    this.lencana,
    this.logo = false,
  });

  final String judul;
  final String subjudul;
  final Widget? lencana;
  final bool logo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final lega = constraints.maxWidth / skalaTeks(context) >= 340;
        final kiri = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (logo) ...[const LogoKantin(), const SizedBox(width: 12)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    judul,
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(subjudul, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        );
        if (lencana == null) return kiri;
        if (lega) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Expanded(child: kiri), const SizedBox(width: 8), lencana!],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [kiri, const SizedBox(height: 8), lencana!],
        );
      },
    );
  }
}
