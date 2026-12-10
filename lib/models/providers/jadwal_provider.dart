import 'package:flutter/foundation.dart';
import '../models/jadwal.dart';
import '../services/db_helper.dart';

class JadwalProvider with ChangeNotifier {
  List<Jadwal> _list = [];
  List<Jadwal> get list => _list;

  final DbHelper _dbHelper = DbHelper();

  // Ambil semua jadwal dari gudang
  Future<void> loadJadwal() async {
    _list = await _dbHelper.getAllJadwal();
    notifyListeners();
  }

  // Tambah jadwal baru
  Future<void> tambahJadwal(Jadwal j) async {
    await _dbHelper.insertJadwal(j);
    await loadJadwal();
  }

  // Hapus jadwal
  Future<void> hapusJadwal(int id) async {
    await _dbHelper.deleteJadwal(id);
    await loadJadwal();
  }

  // Edit jadwal
  Future<void> editJadwal(Jadwal j) async {
    await _dbHelper.updateJadwal(j);
    await loadJadwal();
  }

  // Filter per hari buat halaman Daftar
  List<Jadwal> filterHari(String hari) {
    if (hari == 'Semua') return _list;
    return _list.where((j) => j.hari == hari).toList();
  }

  // Buat Beranda: Jadwal Hari Ini
  List<Jadwal> jadwalHariIni(String hariIni) {
    return _list.where((j) => j.hari == hariIni).toList();
  }
}