import 'package:flutter/material.dart';

import '../model/tugas.dart';

class PanelTugas extends StatefulWidget {
  const PanelTugas({
    super.key,
    required this.judul,
    required this.daftar,
    required this.totalTugas,
    required this.jumlahSelesai,
    required this.galat,
    required this.hanyaBelumSelesai,
    required this.onTambah,
    required this.onUbahStatus,
    required this.onFilterChanged,
  });

  final String judul;
  final List<Tugas> daftar;
  final int totalTugas;
  final int jumlahSelesai;
  final String? galat;
  final bool hanyaBelumSelesai;
  final bool Function(String) onTambah;
  final ValueChanged<int> onUbahStatus;
  final ValueChanged<bool> onFilterChanged;

  @override
  State<PanelTugas> createState() => _PanelTugasState();
}

class _PanelTugasState extends State<PanelTugas> {
  final TextEditingController _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _simpan() {
    if (widget.onTambah(_input.text)) _input.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.judul)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            key: const ValueKey('judul-tugas'),
            controller: _input,
            decoration: InputDecoration(
              labelText: 'Judul tugas',
              hintText: 'Contoh: Rancang UI Flutter',
              border: const OutlineInputBorder(),
              errorText: widget.galat,
            ),
            onSubmitted: (_) => _simpan(),
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: _simpan,
            child: const Text('Tambah tugas'),
          ),
          const SizedBox(height: 16),

          FilterChip(
            key: const ValueKey('filter-belum-selesai'),
            label: const Text('Belum selesai'),
            selected: widget.hanyaBelumSelesai,
            onSelected: widget.onFilterChanged,
          ),

          const SizedBox(height: 12),

          Text(
            '${widget.jumlahSelesai} dari ${widget.totalTugas} selesai',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Divider(),

          if (widget.daftar.isEmpty && widget.totalTugas == 0)
            const Text('Belum ada tugas.'),

          if (widget.daftar.isEmpty &&
              widget.totalTugas > 0 &&
              widget.hanyaBelumSelesai)
            const Text('Tidak ada tugas yang belum selesai.'),

          for (final tugas in widget.daftar)
            CheckboxListTile(
              key: ValueKey(tugas.id),
              title: Text(tugas.judul),
              value: tugas.selesai,
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (_) => widget.onUbahStatus(tugas.id),
            ),
        ],
      ),
    );
  }
}
