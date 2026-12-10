import 'package:flutter/foundation.dart';
import '../models/jadwal.dart';
import '../services/db_helper.dart';

class JadwalProvider with ChangeNotifier {
  List<Jadwal> _list = [];
  List<Jadwal> get list => _list;

  final DbHelper _dbHelper = DbHelper();

  Future<void> loadJadwal() async {
    _list = await _dbHelper.getAllJadwal();
    notifyListeners();
  }

  Future<void> tambahJadwal(Jadwal j) async {
    await _dbHelper.insertJadwal(j);
    await loadJadwal();
  }

  Future<void> hapusJadwal(int id) async {
    await _dbHelper.deleteJadwal(id);
    await loadJadwal();
  }

  Future<void> editJadwal(Jadwal j) async {
    await _dbHelper.updateJadwal(j);
    await loadJadwal();
  }

  List<Jadwal> filterHari(String hari) {
    if (hari == 'Semua') return _list;
    return _list.where((j) => j.hari == hari).toList();
  }

  List<Jadwal> jadwalHariIni(String hariIni) {
    return _list.where((j) => j.hari == hariIni).toList();
  }
}