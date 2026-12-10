class Jadwal {
  final int? id;
  final String hari;
  final String jam;
  final String pelajaran;
  final String tempat;
  final String pengajar;

  Jadwal({
    this.id,
    required this.hari,
    required this.jam,
    required this.pelajaran,
    required this.tempat,
    required this.pengajar,
  });

  // Buat simpan ke SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'hari': hari,
      'jam': jam,
      'pelajaran': pelajaran,
      'tempat': tempat,
      'pengajar': pengajar,
    };
  }

  // Buat baca dari SQLite
  factory Jadwal.fromMap(Map<String, dynamic> map) {
    return Jadwal(
      id: map['id'],
      hari: map['hari'],
      jam: map['jam'],
      pelajaran: map['pelajaran'],
      tempat: map['tempat'],
      pengajar: map['pengajar'],
    );
  }
}