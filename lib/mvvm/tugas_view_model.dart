
import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class TugasViewModel extends ChangeNotifier {
  TugasViewModel(this._repo);

  final RepositoriTugas _repo;
  String? _galat;
  bool _hanyaBelumSelesai = false;

  // Seluruh tugas dari repository.
  List<Tugas> get daftar => _repo.daftar;

  // Daftar tugas berdasarkan filter.
  List<Tugas> get daftarTerlihat {
    if (!_hanyaBelumSelesai) return daftar;

    return daftar.where((tugas) => !tugas.selesai).toList();
  }

  String? get galat => _galat;

  bool get hanyaBelumSelesai => _hanyaBelumSelesai;

  int get totalTugas => daftar.length;

  // Menghitung seluruh tugas.
  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

  bool tambah(String input) {
    _galat = validasiJudul(input);
    final berhasil = _galat == null;

    if (berhasil) {
      _repo.tambah(input.trim());
    }

    notifyListeners();
    return berhasil;
  }

  void ubahStatus(int id) {
    _repo.ubahStatus(id);
    notifyListeners();
  }

  // Mengubah kondisi filter dan memperbarui tampilan.
  void ubahFilter(bool aktif) {
    _hanyaBelumSelesai = aktif;
    notifyListeners();
  }
}
