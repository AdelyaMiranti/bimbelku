import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/jadwal_provider.dart';
import 'list_screen.dart';
import 'form_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<JadwalProvider>(context, listen: false).loadJadwal());
  }

  String getHariIni() {
    // 1=Senin, 7=Minggu
    List<String> hari = ['Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'];
    return hari[DateTime.now().weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JadwalProvider>(context);
    final hariIni = getHariIni();
    final listHariIni = provider.jadwalHariIni(hariIni);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C5CFF),
        title: const Text('BimbelKu', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListScreen())),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Halo, Selamat Datang!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Jadwal Hari Ini - $hariIni', style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 16),
            Expanded(
              child: listHariIni.isEmpty
                  ? const Center(child: Text('Tidak ada jadwal hari ini\nYuk tambah jadwal baru!', textAlign: TextAlign.center))
                  : ListView.builder(
                      itemCount: listHariIni.length,
                      itemBuilder: (context, i) {
                        final j = listHariIni[i];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(backgroundColor: Color(0xFF7C5CFF), child: Text(j.jam, style: TextStyle(color: Colors.white, fontSize: 10))),
                            title: Text(j.pelajaran, style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('${j.tempat} • ${j.pengajar}'),
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(jadwal: j))),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7C5CFF),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen())),
      ),
    );
  }
}