class CampusService {
  CampusService({this.delay = const Duration(milliseconds: 500)});
  final Duration delay;

  final List<Map<String, dynamic>> _schedule = [
    {
      'id': 'c1',
      'name': 'Pemrograman Mobile',
      'room': 'Lab 1',
      'weekday': 1,
      'start': '08:00',
      'end': '10:30',
    },
    {
      'id': 'c2',
      'name': 'Basis Data Lanjut',
      'room': 'R.302',
      'weekday': 1,
      'start': '13:00',
      'end': '15:00',
    },
    {
      'id': 'c3',
      'name': 'Kecerdasan Buatan',
      'room': 'R.201',
      'weekday': 2,
      'start': '10:00',
      'end': '12:00',
    },
    {
      'id': 'c4',
      'name': 'Rekayasa Perangkat Lunak',
      'room': 'R.304',
      'weekday': 3,
      'start': '08:00',
      'end': '10:00',
    },
    {
      'id': 'c5',
      'name': 'Jaringan Komputer',
      'room': 'Lab Jarkom',
      'weekday': 4,
      'start': '13:00',
      'end': '15:30',
    },
    {
      'id': 'c6',
      'name': 'Etika Profesi',
      'room': 'Aula',
      'weekday': 5,
      'start': '09:00',
      'end': '11:00',
    },
  ];

  final List<Map<String, dynamic>> _tasks = [
    {
      'id': 't1',
      'title': 'Tugas Arsitektur MVVM',
      'courseName': 'Pemrograman Mobile',
      'due': '2026-11-28',
      'done': false,
    },
    {
      'id': 't2',
      'title': 'Normalisasi Tabel',
      'courseName': 'Basis Data Lanjut',
      'due': '2026-11-27',
      'done': false,
    },
    {
      'id': 't3',
      'title': 'Review Jurnal AI',
      'courseName': 'Kecerdasan Buatan',
      'due': '2026-11-30',
      'done': true,
    },
  ];

  final List<Map<String, dynamic>> _announcements = [
    {
      'id': 'a1',
      'title': 'Jadwal Ujian Tengah Semester (UTS)',
      'content': 'Pelaksanaan UTS Semester Ganjil dimulai minggu depan. Harap cetak kartu ujian.',
      'date': '2026-11-25',
    },
    {
      'id': 'a2',
      'title': 'Perubahan Jam Layanan Akademik',
      'content': 'Layanan administrasi kampus buka pukul 08.00 - 16.00 WIB.',
      'date': '2026-11-20',
    },
  ];

  Future<List<Map<String, dynamic>>> getSchedule() async {
    await Future.delayed(delay);
    return _schedule;
  }

  Future<List<Map<String, dynamic>>> getTasks() async {
    await Future.delayed(delay);
    return _tasks;
  }

  Future<void> updateTask(String id, {required bool done}) async {
    await Future.delayed(delay ~/ 2);
    _tasks.firstWhere((t) => t['id'] == id)['done'] = done;
  }

  Future<List<Map<String, dynamic>>> getAnnouncements() async {
    await Future.delayed(delay);
    return _announcements;
  }
}
