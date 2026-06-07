class Mahasiswa {
  final int? id;
  final String nim;
  final String nama;
  final String jurusan;
  final int angkatan;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.angkatan,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      id: json['id'],
      nim: json['nim'],
      nama: json['nama'],
      jurusan: json['jurusan'],
      angkatan: json['angkatan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nim': nim,
      'nama': nama,
      'jurusan': jurusan,
      'angkatan': angkatan,
    };
  }

  Mahasiswa copyWith({
    int? id,
    String? nim,
    String? nama,
    String? jurusan,
    int? angkatan,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      jurusan: jurusan ?? this.jurusan,
      angkatan: angkatan ?? this.angkatan,
    );
  }
}
