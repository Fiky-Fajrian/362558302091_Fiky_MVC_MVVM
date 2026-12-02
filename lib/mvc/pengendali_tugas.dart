import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class PengendaliTugas {
  PengendaliTugas(this._repo);

  final RepositoriTugas _repo;
  String? _galat;
  bool _hanyaBelumSelesai = false;

  // Seluruh tugas dari repository.
  List<Tugas> get daftar => _repo.daftar;

  // Daftar tugas yang ditampilkan sesuai filter.
  List<Tugas> get daftarTerlihat {
    if (!_hanyaBelumSelesai) return daftar;

    return daftar.where((tugas) => !tugas.selesai).toList();
  }

  String? get galat => _galat;

  bool get hanyaBelumSelesai => _hanyaBelumSelesai;

  int get totalTugas => daftar.length;

  // Menghitung seluruh tugas, bukan hanya yang terlihat.
  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

  bool tambah(String input) {
    _galat = validasiJudul(input);

    if (_galat != null) return false;

    _repo.tambah(input.trim());
    return true;
  }

  void ubahStatus(int id) => _repo.ubahStatus(id);

  void ubahFilter(bool aktif) {
    _hanyaBelumSelesai = aktif;
  }
}
