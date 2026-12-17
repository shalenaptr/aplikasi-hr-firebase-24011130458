import '../models/karyawan.dart';

// Data simulasi untuk latihan Provider dan Riverpod.
final List<Karyawan> dummyKaryawan = [
  Karyawan(
    nik: '100001',
    nama: 'Andi Pratama',
    divisi: 'Engineering',
    gajiPokok: 7500000,
    aktif: true,
    tanggalMasuk: DateTime(2022, 1, 10),
    skills: ['Flutter', 'Dart'],
  ),
  Karyawan(
    nik: '100002',
    nama: 'Budi Santoso',
    divisi: 'Finance',
    gajiPokok: 6500000,
    aktif: true,
    tanggalMasuk: DateTime(2021, 5, 15),
    skills: ['Excel', 'Akuntansi'],
  ),
  Karyawan(
    nik: '100003',
    nama: 'Citra Lestari',
    divisi: 'HR',
    gajiPokok: 6000000,
    aktif: true,
    tanggalMasuk: DateTime(2023, 2, 1),
    skills: ['Recruitment', 'Komunikasi'],
  ),
  Karyawan(
    nik: '100004',
    nama: 'Dedi Kurniawan',
    divisi: 'Marketing',
    gajiPokok: 6800000,
    aktif: true,
    tanggalMasuk: DateTime(2022, 8, 20),
    skills: ['Digital Marketing', 'SEO'],
  ),
  Karyawan(
    nik: '100005',
    nama: 'Eka Putri',
    divisi: 'Sales',
    gajiPokok: 5500000,
    aktif: true,
    tanggalMasuk: DateTime(2024, 1, 5),
    skills: ['Sales', 'Negotiation'],
  ),
  Karyawan(
    nik: '100006',
    nama: 'Fajar Ramadhan',
    divisi: 'Engineering',
    gajiPokok: 8000000,
    aktif: true,
    tanggalMasuk: DateTime(2021, 3, 12),
    skills: ['Backend', 'Laravel'],
  ),
  Karyawan(
    nik: '100007',
    nama: 'Gita Anggraini',
    divisi: 'Finance',
    gajiPokok: 6200000,
    aktif: true,
    tanggalMasuk: DateTime(2023, 6, 18),
    skills: ['Accounting', 'Tax'],
  ),
  Karyawan(
    nik: '100008',
    nama: 'Hendra Wijaya',
    divisi: 'HR',
    gajiPokok: 6300000,
    aktif: true,
    tanggalMasuk: DateTime(2022, 11, 7),
    skills: ['HR Management'],
  ),
  Karyawan(
    nik: '100009',
    nama: 'Intan Permata',
    divisi: 'Marketing',
    gajiPokok: 7000000,
    aktif: true,
    tanggalMasuk: DateTime(2023, 9, 14),
    skills: ['Branding', 'Content'],
  ),
  Karyawan(
    nik: '100010',
    nama: 'Joko Saputra',
    divisi: 'Sales',
    gajiPokok: 5800000,
    aktif: true,
    tanggalMasuk: DateTime(2024, 2, 20),
    skills: ['Sales', 'Customer Service'],
  ),
];

Karyawan? cariKaryawan(String nik) {
  for (final karyawan in dummyKaryawan) {
    if (karyawan.nik == nik) {
      return karyawan;
    }
  }
  return null;
}
