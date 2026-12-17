import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenu() => const [
        MenuItem(
          id: 'm01',
          nama: 'Nasi Merah Ayam Panggang',
          kategori: 'Makanan Berat',
          harga: 18000,
          deskripsi:
              'Nasi merah pulen dengan dada ayam panggang bumbu rempah, lalapan segar, dan sambal matah.',
        ),
        MenuItem(
          id: 'm02',
          nama: 'Gado-Gado Betawi',
          kategori: 'Makanan Berat',
          harga: 14000,
          deskripsi:
              'Sayuran rebus, tahu, telur rebus, dan bumbu kacang kental.',
        ),
        MenuItem(
          id: 'm03',
          nama: 'Soto Banjar Hangat',
          kategori: 'Makanan Berat',
          harga: 15000,
          deskripsi:
              'Kuah rempah hangat dengan suwiran ayam kampung, ketupat, dan jeruk nipis.',
        ),
        MenuItem(
          id: 'm04',
          nama: 'Mie Ayam Spesial',
          kategori: 'Makanan Berat',
          harga: 13000,
          deskripsi: 'Mie kenyal dengan ayam kecap, sawi, dan kuah kaldu.',
        ),
        MenuItem(
          id: 'm05',
          nama: 'Jus Alpukat Segar',
          kategori: 'Minuman',
          harga: 12000,
          deskripsi: 'Alpukat mentega kocok dengan gula aren organik, tanpa pemanis buatan.',
        ),
        MenuItem(
          id: 'm06',
          nama: 'Es Teh Manis',
          kategori: 'Minuman',
          harga: 4000,
          deskripsi: 'Teh melati dingin dengan gula asli.',
        ),
        MenuItem(
          id: 'm07',
          nama: 'Kopi Susu Gula Aren',
          kategori: 'Minuman',
          harga: 12000,
          deskripsi: 'Espresso, susu segar, dan sirup gula aren.',
        ),
        MenuItem(
          id: 'm08',
          nama: 'Tempe Mendoan Hangat',
          kategori: 'Camilan',
          harga: 8000,
          deskripsi: 'Tiga potong tempe mendoan daun bawang dengan sambal kecap rawit.',
        ),
        MenuItem(
          id: 'm09',
          nama: 'Pisang Goreng',
          kategori: 'Camilan',
          harga: 8000,
          deskripsi: 'Pisang kepok goreng renyah, isi tiga potong.',
        ),
        MenuItem(
          id: 'm10',
          nama: 'Roti Bakar Cokelat',
          kategori: 'Camilan',
          harga: 10000,
          deskripsi: 'Roti bakar dengan olesan cokelat dan taburan keju.',
        ),
      ];
}
