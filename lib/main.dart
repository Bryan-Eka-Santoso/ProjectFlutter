import 'package:flutter/material.dart';
import 'screens/AKUN.dart';
import 'screens/AKUNPANTIASUHAN.dart';
import 'screens/BERANDA.dart';
import 'screens/BERANDARELAWAN.dart';
import 'screens/CARIKOMUNITASATAUPESAN.dart';
import 'screens/CARIPENGGUNAATAUPESAN.dart';
import 'screens/CHANGEEN.dart';
import 'screens/CHANGEINDO.dart';
import 'screens/DAFTAR1.dart';
import 'screens/DAFTAR2.dart';
import 'screens/DAFTAR3.dart';
import 'screens/DAFTAR4.dart';
import 'screens/DAFTAR5.dart';
import 'screens/DAFTAR6.dart';
import 'screens/DALAMPESANKOMUNITASDK.dart';
import 'screens/DALAMPESANKOMUNITASSBY.dart';
import 'screens/DALAMPESANPANTI.dart';
import 'screens/DAMPAK.dart';
import 'screens/DETAILDONASI.dart';
import 'screens/DOASELENGKAPNYA.dart';
import 'screens/DOASELENGKAPNYA2.dart';
import 'screens/DOASELENGKAPNYALOAD.dart';
import 'screens/DONASI.dart';
import 'screens/DONASISELENGKAPNYA.dart';
import 'screens/EDITAKUN.dart';
import 'screens/INFORMASIDONASI.dart';
import 'screens/INFORMASIPENGGUNAANDANA.dart';
import 'screens/KEBUTUHANPANTI.dart';
import 'screens/KOMUNITAS.dart';
import 'screens/LAPORANKEGIATAN.dart';
import 'screens/MASUK1.dart';
import 'screens/MASUK2.dart';
import 'screens/MASUK3.dart';
import 'screens/MASUK4.dart';
import 'screens/MASUK5.dart';
import 'screens/MEDIA.dart';
import 'screens/MENUSCREEN.dart';
import 'screens/MLOADING1.dart';
import 'screens/MLOADING2.dart';
import 'screens/MLOADING3.dart';
import 'screens/MLOADING4.dart';
import 'screens/MLOADING5.dart';
import 'screens/MLOADING6.dart';
import 'screens/NOTIFIKASIKABAR.dart';
import 'screens/NOTIFIKASIPEMBERITAHUAN.dart';
import 'screens/PEMBAYARANQRIS1.dart';
import 'screens/PEMBAYARANQRIS2.dart';
import 'screens/PEMBAYARANQRIS3.dart';
import 'screens/PENCAIRANDANA.dart';
import 'screens/PENGATURAN.dart';
import 'screens/PESAN.dart';
import 'screens/PROFILPANTIKEBUTUHAN.dart';
import 'screens/PROFILPANTIPOSTINGAN.dart';
import 'screens/PROFILPANTIPOSTINGAN2.dart';
import 'screens/RIWAYATDONATUR.dart';
import 'screens/SEKITAR.dart';
import 'screens/SPLASHSCREEN1.dart';
import 'screens/SPLASHSCREEN2.dart';
import 'screens/SPLASHSCREEN3.dart';
import 'screens/TAMBAHPOSTINGAN.dart';
import 'screens/TAMBAHPOSTINGAN2.dart';
import 'screens/TAMBAHPOSTINGAN3.dart';
import 'screens/TAMBAHPOSTINGANLOAD.dart';    
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/AKUN',
      routes: {
			'/AKUN': (context) => const AKUN(),
			'/AKUNPANTIASUHAN': (context) => const AKUNPANTIASUHAN(),
			'/BERANDA': (context) => const BERANDA(),
			'/BERANDARELAWAN': (context) => const BERANDARELAWAN(),
			'/CARIKOMUNITASATAUPESAN': (context) => const CARIKOMUNITASATAUPESAN(),
			'/CARIPENGGUNAATAUPESAN': (context) => const CARIPENGGUNAATAUPESAN(),
			'/CHANGEEN': (context) => const CHANGEEN(),
			'/CHANGEINDO': (context) => const CHANGEINDO(),
			'/DAFTAR1': (context) => const DAFTAR1(),
			'/DAFTAR2': (context) => const DAFTAR2(),
			'/DAFTAR3': (context) => const DAFTAR3(),
			'/DAFTAR4': (context) => const DAFTAR4(),
			'/DAFTAR5': (context) => const DAFTAR5(),
			'/DAFTAR6': (context) => const DAFTAR6(),
			'/DALAMPESANKOMUNITASDK': (context) => const DALAMPESANKOMUNITASDK(),
			'/DALAMPESANKOMUNITASSBY': (context) => const DALAMPESANKOMUNITASSBY(),
			'/DALAMPESANPANTI': (context) => const DALAMPESANPANTI(),
			'/DAMPAK': (context) => const DAMPAK(),
			'/DETAILDONASI': (context) => const DETAILDONASI(),
			'/DOASELENGKAPNYA': (context) => const DOASELENGKAPNYA(),
			'/DOASELENGKAPNYA2': (context) => const DOASELENGKAPNYA2(),
			'/DOASELENGKAPNYALOAD': (context) => const DOASELENGKAPNYALOAD(),
			'/DONASI': (context) => const DONASI(),
			'/DONASISELENGKAPNYA': (context) => const DONASISELENGKAPNYA(),
			'/EDITAKUN': (context) => const EDITAKUN(),
			'/INFORMASIDONASI': (context) => const INFORMASIDONASI(),
			'/INFORMASIPENGGUNAANDANA': (context) => const INFORMASIPENGGUNAANDANA(),
			'/KEBUTUHANPANTI': (context) => const KEBUTUHANPANTI(),
			'/KOMUNITAS': (context) => const KOMUNITAS(),
			'/LAPORANKEGIATAN': (context) => const LAPORANKEGIATAN(),
			'/MASUK1': (context) => const MASUK1(),
			'/MASUK2': (context) => const MASUK2(),
			'/MASUK3': (context) => const MASUK3(),
			'/MASUK4': (context) => const MASUK4(),
			'/MASUK5': (context) => const MASUK5(),
			'/MEDIA': (context) => const MEDIA(),
			'/MENUSCREEN': (context) => const MENUSCREEN(),
			'/MLOADING1': (context) => const MLOADING1(),
			'/MLOADING2': (context) => const MLOADING2(),
			'/MLOADING3': (context) => const MLOADING3(),
			'/MLOADING4': (context) => const MLOADING4(),
			'/MLOADING5': (context) => const MLOADING5(),
			'/MLOADING6': (context) => const MLOADING6(),
			'/NOTIFIKASIKABAR': (context) => const NOTIFIKASIKABAR(),
			'/NOTIFIKASIPEMBERITAHUAN': (context) => const NOTIFIKASIPEMBERITAHUAN(),
			'/PEMBAYARANQRIS1': (context) => const PEMBAYARANQRIS1(),
			'/PEMBAYARANQRIS2': (context) => const PEMBAYARANQRIS2(),
			'/PEMBAYARANQRIS3': (context) => const PEMBAYARANQRIS3(),
			'/PENCAIRANDANA': (context) => const PENCAIRANDANA(),
			'/PENGATURAN': (context) => const PENGATURAN(),
			'/PESAN': (context) => const PESAN(),
			'/PROFILPANTIKEBUTUHAN': (context) => const PROFILPANTIKEBUTUHAN(),
			'/PROFILPANTIPOSTINGAN': (context) => const PROFILPANTIPOSTINGAN(),
			'/PROFILPANTIPOSTINGAN2': (context) => const PROFILPANTIPOSTINGAN2(),
			'/RIWAYATDONATUR': (context) => const RIWAYATDONATUR(),
			'/SEKITAR': (context) => const SEKITAR(),
			'/SPLASHSCREEN1': (context) => const SPLASHSCREEN1(),
			'/SPLASHSCREEN2': (context) => const SPLASHSCREEN2(),
			'/SPLASHSCREEN3': (context) => const SPLASHSCREEN3(),
			'/TAMBAHPOSTINGAN': (context) => const TAMBAHPOSTINGAN(),
			'/TAMBAHPOSTINGAN2': (context) => const TAMBAHPOSTINGAN2(),
			'/TAMBAHPOSTINGAN3': (context) => const TAMBAHPOSTINGAN3(),
			'/TAMBAHPOSTINGANLOAD': (context) => const TAMBAHPOSTINGANLOAD(),
      },
    );
  }
}