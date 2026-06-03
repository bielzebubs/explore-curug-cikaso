import '../models/quiz_model.dart';
import '../models/gallery_model.dart';

class AppData {
  // ===== INFO DATA =====
  static const String sejarahText = '''
Curug Cikaso merupakan air terjun yang terletak di Desa Cibitung, Kecamatan Cibitung, Kabupaten Sukabumi, Jawa Barat. Nama "Cikaso" berasal dari bahasa Sunda yang berarti sungai yang mengalir deras.

Air terjun ini terbentuk dari Sungai Cikaso yang mengalir melalui bebatuan vulkanik membentuk tiga aliran bertingkat yang indah dan unik. Kawasan ini telah dikenal oleh warga lokal sejak lama namun baru mulai diperkenalkan ke wisatawan luar daerah dalam beberapa tahun terakhir.

Keindahan alam Curug Cikaso menjadikannya salah satu destinasi tersembunyi (hidden gem) di Jawa Barat yang memiliki potensi wisata sangat besar namun belum banyak diekspos oleh media digital.
''';

  static const List<Map<String, String>> detailInfo = [
    {'key': 'Nama Resmi', 'value': 'Curug Cikaso'},
    {'key': 'Desa', 'value': 'Cibitung'},
    {'key': 'Kecamatan', 'value': 'Cibitung'},
    {'key': 'Kabupaten', 'value': 'Sukabumi'},
    {'key': 'Provinsi', 'value': 'Jawa Barat'},
    {'key': 'Jenis Wisata', 'value': 'Wisata Alam'},
    {'key': 'Jumlah Terjun', 'value': '3 Aliran'},
    {'key': 'Status', 'value': 'Hidden Gem'},
  ];

  static const String lokasiText = '''
Curug Cikaso dapat dicapai dari pusat kota Sukabumi dengan berkendara sekitar 2–3 jam melewati jalan pedesaan yang menantang namun indah.

Setelah tiba di Desa Cibitung, wisatawan perlu menyewa perahu tradisional milik warga setempat untuk menyeberangi Sungai Cikaso guna mencapai kaki air terjun. Pengalaman menyeberangi sungai dengan perahu ini menjadi salah satu daya tarik tersendiri.
''';

  static const List<Map<String, String>> lokasiDetail = [
    {'key': 'Dari Sukabumi', 'value': '±2–3 jam'},
    {'key': 'Dari Jakarta', 'value': '±4–5 jam'},
    {'key': 'Koordinat', 'value': '7.14°S, 106.63°E'},
    {'key': 'Akses Terakhir', 'value': 'Perahu tradisional'},
    {'key': 'HTM Perahu', 'value': 'Rp 10.000/orang'},
    {'key': 'Jam Operasional', 'value': '07.00 – 17.00'},
  ];

  static const List<Map<String, dynamic>> keunikan = [
    {
      'icon': '💧',
      'title': 'Tiga Aliran Berdampingan',
      'desc':
          'Curug Cikaso memiliki keunikan berupa tiga aliran air terjun yang berdampingan dalam satu kawasan — Curug Cikaso (tengah), Curug Cikawung (kiri), dan Curug Cikahuripan (kanan).',
    },
    {
      'icon': '🌿',
      'title': 'Hutan Tropis Asri',
      'desc':
          'Dikelilingi oleh hutan tropis yang masih sangat alami dan belum banyak tersentuh aktivitas manusia, menjadikan udara di sekitarnya sangat segar.',
    },
    {
      'icon': '🚤',
      'title': 'Perahu Tradisional',
      'desc':
          'Pengalaman unik menyeberangi sungai menggunakan perahu kayu tradisional milik warga lokal untuk mencapai kaki air terjun.',
    },
    {
      'icon': '🏊',
      'title': 'Kolam Alami',
      'desc':
          'Terdapat kolam alami yang terbentuk di bawah air terjun dengan air yang jernih dan berwarna kehijauan, cocok untuk berenang.',
    },
    {
      'icon': '📍',
      'title': 'Hidden Gem Sukabumi',
      'desc':
          'Tergolong destinasi underrated yang belum banyak diketahui wisatawan luar, memberikan pengalaman wisata alam yang lebih autentik dan tenang.',
    },
  ];

  // ===== GALLERY DATA =====
  static const List<GalleryItem> galleryItems = [
    GalleryItem(
      id: '1',
      title: 'Air Terjun Utama',
      description:
          'Curug Cikaso — aliran air terjun tengah yang paling tinggi dan deras.',
      category: 'Air Terjun',
      imageUrl: 'assets/images/air_terjun_utama.jpg',
      placeholderColor: '1A6B3C',
    ),
    GalleryItem(
      id: '2',
      title: 'Kolam Alami',
      description:
          'Kolam berwarna hijau toska yang terbentuk secara alami di bawah air terjun.',
      category: 'Kolam',
      imageUrl: 'assets/images/kolam_alami.jpg',
      placeholderColor: '2196A0',
    ),
    GalleryItem(
      id: '3',
      title: 'Hutan Tropis',
      description:
          'Vegetasi hutan tropis yang lebat mengelilingi kawasan Curug Cikaso.',
      category: 'Hutan',
      imageUrl: 'assets/images/hutan_tropis.jpg',
      placeholderColor: '228048',
    ),
    GalleryItem(
      id: '4',
      title: 'Perahu Tradisional',
      description:
          'Perahu kayu tradisional yang digunakan untuk menyeberangi sungai menuju air terjun.',
      category: 'Perahu',
      imageUrl: 'assets/images/perahu_tradisional.jpg',
      placeholderColor: '8B5E3C',
    ),
    GalleryItem(
      id: '5',
      title: 'Curug Cikawung',
      description:
          'Salah satu dari tiga aliran air terjun yang ada di kawasan Curug Cikaso.',
      category: 'Air Terjun',
      imageUrl: 'assets/images/curug_cikawung.jpg',
      placeholderColor: '1A6B3C',
    ),
    GalleryItem(
      id: '6',
      title: 'Panorama Alam',
      description: 'Pemandangan alam dari sekitar kawasan wisata Curug Cikaso.',
      category: 'Hutan',
      imageUrl: 'assets/images/panorama_alam.jpg',
      placeholderColor: '155E2E',
    ),
    GalleryItem(
      id: '7',
      title: 'Kejernihan Air',
      description: 'Air yang jernih dan menyegarkan di kawasan Curug Cikaso.',
      category: 'Kolam',
      imageUrl: 'assets/images/kejernihan_air.jpg',
      placeholderColor: '1989B0',
    ),
    GalleryItem(
      id: '8',
      title: 'Sungai Cikaso',
      description:
          'Sungai Cikaso yang menjadi sumber dari tiga air terjun yang memukau.',
      category: 'Perahu',
      imageUrl: 'assets/images/sungai_cikaso.jpg',
      placeholderColor: '145A84',
    ),
  ];

  // ===== QUIZ DATA =====
  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Di kabupaten manakah Curug Cikaso berada?',
      options: [
        'Kabupaten Bandung',
        'Kabupaten Sukabumi',
        'Kabupaten Bogor',
        'Kabupaten Cianjur'
      ],
      correctIndex: 1,
      explanation:
          'Curug Cikaso terletak di Desa Cibitung, Kabupaten Sukabumi, Jawa Barat.',
    ),
    QuizQuestion(
      question: 'Berapa jumlah aliran air terjun yang ada di Curug Cikaso?',
      options: ['Dua aliran', 'Empat aliran', 'Tiga aliran', 'Lima aliran'],
      correctIndex: 2,
      explanation:
          'Curug Cikaso memiliki tiga aliran: Curug Cikaso (tengah), Curug Cikawung (kiri), dan Curug Cikahuripan (kanan).',
    ),
    QuizQuestion(
      question: 'Dari bahasa apa nama "Cikaso" berasal?',
      options: [
        'Bahasa Betawi',
        'Bahasa Jawa',
        'Bahasa Melayu',
        'Bahasa Sunda'
      ],
      correctIndex: 3,
      explanation:
          'Nama "Cikaso" berasal dari bahasa Sunda yang berarti sungai yang mengalir deras.',
    ),
    QuizQuestion(
      question: 'Apa yang digunakan wisatawan untuk menuju kaki air terjun?',
      options: [
        'Jembatan gantung',
        'Perahu tradisional',
        'Jalan setapak kayu',
        'Kereta gantung'
      ],
      correctIndex: 1,
      explanation:
          'Wisatawan harus menyewa perahu tradisional milik warga setempat untuk menyeberangi Sungai Cikaso.',
    ),
    QuizQuestion(
      question: 'Curug Cikaso dikenal sebagai jenis destinasi wisata apa?',
      options: [
        'Wisata kuliner',
        'Wisata budaya',
        'Hidden gem / underrated',
        'Wisata belanja'
      ],
      correctIndex: 2,
      explanation:
          'Curug Cikaso tergolong destinasi underrated atau hidden gem yang belum banyak diketahui wisatawan luar daerah.',
    ),
    QuizQuestion(
      question: 'Di desa manakah Curug Cikaso terletak?',
      options: [
        'Desa Palabuhanratu',
        'Desa Cibitung',
        'Desa Cikembar',
        'Desa Surade'
      ],
      correctIndex: 1,
      explanation:
          'Curug Cikaso terletak di Desa Cibitung, Kecamatan Cibitung, Kabupaten Sukabumi.',
    ),
    QuizQuestion(
      question:
          'Berapa lama perjalanan dari pusat kota Sukabumi ke Curug Cikaso?',
      options: ['30 menit', '1 jam', '2–3 jam', '5–6 jam'],
      correctIndex: 2,
      explanation:
          'Perjalanan dari pusat kota Sukabumi ke Curug Cikaso memakan waktu sekitar 2–3 jam berkendara.',
    ),
    QuizQuestion(
      question: 'Apa yang membuat kolam di Curug Cikaso terlihat unik?',
      options: [
        'Berwarna merah muda',
        'Berwarna biru tua',
        'Sangat panas',
        'Jernih berwarna hijau toska'
      ],
      correctIndex: 3,
      explanation:
          'Kolam alami di dasar Curug Cikaso berwarna hijau toska yang jernih, terbentuk dari pantulan cahaya dan mineral alami.',
    ),
    QuizQuestion(
      question: 'Apa nama sungai yang membentuk Curug Cikaso?',
      options: [
        'Sungai Citarum',
        'Sungai Ciliwung',
        'Sungai Cikaso',
        'Sungai Cisadane'
      ],
      correctIndex: 2,
      explanation:
          'Curug Cikaso terbentuk dari aliran Sungai Cikaso yang melewati bebatuan vulkanik.',
    ),
    QuizQuestion(
      question: 'Di provinsi manakah Curug Cikaso berada?',
      options: ['Jawa Tengah', 'Banten', 'DKI Jakarta', 'Jawa Barat'],
      correctIndex: 3,
      explanation:
          'Curug Cikaso berada di Provinsi Jawa Barat, tepatnya di Kabupaten Sukabumi.',
    ),
  ];

  // ===== HOME HIGHLIGHTS =====
  static const List<Map<String, String>> highlights = [
    {'icon': '💧', 'text': 'Tiga aliran air terjun berdampingan yang unik'},
    {'icon': '🌿', 'text': 'Dikelilingi hutan tropis yang masih sangat asri'},
    {'icon': '🗺️', 'text': 'Terletak di Kabupaten Sukabumi, Jawa Barat'},
    {'icon': '⭐', 'text': 'Destinasi hidden gem dengan potensi besar'},
  ];

  static const List<Map<String, String>> bannerStats = [
    {'value': '±84m', 'label': 'Tinggi Terjun'},
    {'value': '3', 'label': 'Aliran'},
    {'value': 'Hidden\nGem', 'label': 'Status'},
  ];
}
