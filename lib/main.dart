import 'package:flutter/material.dart';

void main() {
  runApp(const BerhitungYukApp());
}

class BerhitungYukApp extends StatelessWidget {
  const BerhitungYukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Berhitung Yuk', // <-- Nama aplikasinya sudah dipatenkan di sini
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto', // Ganti dengan font yang kamu pakai di Figma
      ),
      home: const HomePage(),
    );
  }
}

// ==========================================
// HALAMAN 1: HOMEPAGE
// ==========================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Biru & Kuning
          Column(
            children: [
              Expanded(
                flex: 5,
                child: Container(
                  color: const Color(0xFF8CD4F5),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  color: const Color(0xFFFFF0A5),
                ),
              ),
            ],
          ),
          // Kartu Putih di Tengah
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),
                  const Text(
                    'Baca basmallah sebelum\nbelajar',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1B4E75),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيم',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(flex: 2),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FiturPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFF07C),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "LET'S\nLEARN!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1B4E75),
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// HALAMAN 2: FITUR DEFAULT
// ==========================================
class FiturPage extends StatelessWidget {
  const FiturPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Bagian Atas
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              color: const Color(0xFF2898EE),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'BERHITUNG YUK',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFF07C),
                        shadows: [
                          Shadow(
                            offset: const Offset(2, 3),
                            blurRadius: 0,
                            color: Colors.black.withOpacity(0.6),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 50),
                    // Baris Menu 1
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildMenuCard(
                            title: 'ARITMATIKA',
                            iconContent: const Text(
                              '+ -\n× ÷',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            onTap: null,
                          ),
                          _buildMenuCard(
                            title: 'BANGUN DATAR',
                            iconContent: const Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 5,
                              runSpacing: 5,
                              children: [
                                Icon(Icons.square, color: Colors.white, size: 28),
                                Icon(Icons.circle, color: Colors.white, size: 28),
                                Icon(Icons.change_history, color: Colors.white, size: 32),
                              ],
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const BangunDatarPage(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Baris Menu 2
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildMenuCard(
                            title: 'BANGUN RUANG',
                            iconContent: const Icon(Icons.category, color: Colors.white, size: 45),
                            onTap: null,
                          ),
                          _buildMenuCard(
                            title: 'PENGUKURAN',
                            iconContent: const Icon(Icons.straighten, color: Colors.white, size: 45),
                            onTap: null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bagian Bawah
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              color: const Color(0xFFFFF0A5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required Widget iconContent,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFF194A70),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 0),
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Center(child: iconContent),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// HALAMAN 3: BANGUN DATAR DEFAULT
// ==========================================
class BangunDatarPage extends StatelessWidget {
  const BangunDatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Bagian Atas (Biru)
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              color: const Color(0xFF2898EE), // Biru utama
              child: SafeArea(
                child: Column(
                  children: [
                    // Tombol Back
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context); // Kembali ke menu utama
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF07C), // Kuning
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF1B4E75),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Judul Halaman
                    Text(
                      'BANGUN DATAR',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFF07C), // Kuning
                        shadows: [
                          Shadow(
                            offset: const Offset(2, 2),
                            blurRadius: 0,
                            color: Colors.black.withOpacity(0.6),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // List Tombol Materi
                    _buildPillButton(context, title: 'SIFAT-SIFAT GEOMETRI', onTap: null),
                    const SizedBox(height: 20),
                    _buildPillButton(context, title: 'RUMUS KELILING', onTap: null),
                    const SizedBox(height: 20),
                    _buildPillButton(context, title: 'RUMUS LUAS', onTap: null),
                    const SizedBox(height: 20),
                    _buildPillButton(
                      context, 
                      title: 'HITUNG YUK', 
                      onTap: () {
                        // Cuma tombol ini yang pindah halaman
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HitungYukPage(),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bagian Bawah (Kuning)
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              color: const Color(0xFFFFF0A5),
            ),
          ),
        ],
      ),
    );
  }

  // Widget bantuan untuk bikin tombol kapsul
  Widget _buildPillButton(BuildContext context, {required String title, required VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 250, // Lebar tombol seragam
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF07C), // Kuning
          borderRadius: BorderRadius.circular(30), // Bikin bentuk kapsul (rounded)
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B4E75), // Biru tua teks
          ),
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN 4: HITUNG YUK (DENGAN HOVER & DROPDOWN PANJANG)
// ==========================================
class HitungYukPage extends StatefulWidget {
  const HitungYukPage({super.key});

  @override
  State<HitungYukPage> createState() => _HitungYukPageState();
}

class _HitungYukPageState extends State<HitungYukPage> {
  bool isDropdownOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Bagian Atas (Biru)
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              color: const Color(0xFF2898EE),
              child: SafeArea(
                child: Column(
                  children: [
                    // Tombol Back
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF07C),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF1B4E75),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Kapsul Judul "HITUNG YUK"
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF07C),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'HITUNG YUK',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B4E75),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // Tulisan LUAS
                    const Text(
                      'LUAS',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFFFFF07C),
                        shadows: [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 0,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // --- KOMPONEN DROPDOWN CUSTOM ---
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 1. Tombol Trigger Dropdown (Dibikin panjang)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isDropdownOpen = !isDropdownOpen;
                            });
                          },
                          child: Container(
                            width: 220, // Lebar dibuat memanjang
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF07C),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              children: [
                                // Icon ditaruh di kiri
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: Color(0xFF1B4E75),
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        // 2. Isi Dropdown
                        if (isDropdownOpen) ...[
                          const SizedBox(height: 5),
                          Container(
                            width: 220, // Lebarnya sama dengan tombol di atas
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF07C),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                // Pakai widget custom yang ada efek hover-nya
                                HoverableDropdownItem(
                                  title: 'Lingkaran',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LingkaranPage()),
                                    );
                                  },
                                ),
                                const SizedBox(height: 5),
                                HoverableDropdownItem(
                                  title: 'Segitiga',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const SegitigaPage()),
                                    );
                                  },
                                ),
                                const SizedBox(height: 5),
                                HoverableDropdownItem(
                                  title: 'Persegi',
                                  onTap: null, // Pajangan
                                ),
                                const SizedBox(height: 5),
                                HoverableDropdownItem(
                                  title: 'Persegi Panjang',
                                  onTap: null, // Pajangan
                                ),
                              ],
                            ),
                          ),
                        ]
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bagian Bawah (Kuning)
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              color: const Color(0xFFFFF0A5),
            ),
          ),
        ],
      ),
    );
  }
}

// --- WIDGET KHUSUS UNTUK EFEK HOVER ---
class HoverableDropdownItem extends StatefulWidget {
  final String title;
  final VoidCallback? onTap;

  const HoverableDropdownItem({super.key, required this.title, this.onTap});

  @override
  State<HoverableDropdownItem> createState() => _HoverableDropdownItemState();
}

class _HoverableDropdownItemState extends State<HoverableDropdownItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),   // Saat mouse masuk
      onExit: (_) => setState(() => isHovered = false),  // Saat mouse keluar
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            // Ganti warna background kalau di-hover
            color: isHovered ? const Color(0xFF1B4E75).withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(15), // Bentuk kapsul
          ),
          child: Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B4E75),
            ),
          ),
        ),
      ),
    );
  }
}


// ==========================================
// HALAMAN 5: LINGKARAN (SUDAH DIPERBAIKI SESUAI FIGMA)
// ==========================================
class LingkaranPage extends StatefulWidget {
  const LingkaranPage({super.key});

  @override
  State<LingkaranPage> createState() => _LingkaranPageState();
}

class _LingkaranPageState extends State<LingkaranPage> {
  final TextEditingController _radiusController = TextEditingController();
  double? _inputRadius;
  double? _luas;

  void _hitungLuas() {
    if (_radiusController.text.isNotEmpty) {
      setState(() {
        String inputAngka = _radiusController.text.replaceAll(',', '.');
        _inputRadius = double.tryParse(inputAngka);
        
        if (_inputRadius != null) {
          _luas = 3.14 * _inputRadius! * _inputRadius!;
        }
      });
    }
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // --- BAGIAN ATAS (Biru) ---
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                color: const Color(0xFF2898EE),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Tombol Back
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF07C),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.arrow_back, color: Color(0xFF1B4E75)),
                              ),
                            ),
                          ),
                        ),
                        
                        // Kapsul HITUNG YUK
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF07C),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'HITUNG YUK',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B4E75)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        
                        // Teks LUAS
                        const Text(
                          'LUAS',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFFFFF07C),
                            shadows: [Shadow(offset: Offset(2, 2), blurRadius: 0, color: Colors.black54)],
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Indikator Lingkaran
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF07C),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_box_outlined, size: 16, color: Color(0xFF1B4E75)),
                              SizedBox(width: 5),
                              Text('Lingkaran', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75))),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // --- KOTAK KUNING UTAMA ---
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 30),
                          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0A5), 
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Row: Gambar & Rumus Penting
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  // Lingkaran diperbesar dan dikasih border
                                  Container(
                                    width: 85, 
                                    height: 85,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2898EE),
                                      shape: BoxShape.circle,
                                      border: Border.all(color: const Color(0xFF1B4E75), width: 1.5),
                                    ),
                                  ),
                                  // Kotak Rumus Penting lengkap
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF194A70), 
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('RUMUS PENTING', style: TextStyle(color: Color(0xFFFFF07C), fontSize: 10, fontWeight: FontWeight.bold)),
                                        SizedBox(height: 6),
                                        Text('Luas = π × r²', style: TextStyle(color: Colors.white, fontSize: 12)),
                                        Text('π = 3.14', style: TextStyle(color: Colors.white, fontSize: 12)),
                                        Text('r = Jari-Jari Lingkaran', style: TextStyle(color: Colors.white, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),

                              // Row: Input Jari-jari
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Label Jari-Jari kapsul biru
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF194A70),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: const Text(
                                      'Jari-Jari (cm)',
                                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFF07C), fontSize: 13),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(':', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75), fontSize: 20)),
                                  const SizedBox(width: 8),
                                  // Kotak Input kuning
                                  Container(
                                    width: 70,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF07C),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: TextField(
                                      controller: _radiusController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75)),
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.only(bottom: 12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),

                              // Tombol Mulai Hitung (Biru teks Kuning)
                              ElevatedButton(
                                onPressed: _hitungLuas,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF194A70), // Biru Gelap
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                                ),
                                child: const Text(
                                  'Mulai Hitung',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFF07C), fontSize: 15),
                                ),
                              ),

                              // --- HASIL HITUNGAN ---
                              if (_luas != null) ...[
                                const SizedBox(height: 25),
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF194A70),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      const Text('Luas = π × r²', style: TextStyle(color: Colors.white, fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text('Luas = 3.14 × $_inputRadius²', style: TextStyle(color: Colors.white, fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Luas = ${_luas!.toStringAsFixed(2)} cm²', 
                                        style: const TextStyle(color: Color(0xFFFFF07C), fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ]
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // --- BAGIAN BAWAH (Kuning) ---
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                color: const Color(0xFFFFF0A5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ==========================================
// HALAMAN 6: SEGITIGA (DENGAN FUNGSI HITUNG & INPUT GANDA)
// ==========================================
class SegitigaPage extends StatefulWidget {
  const SegitigaPage({super.key});

  @override
  State<SegitigaPage> createState() => _SegitigaPageState();
}

class _SegitigaPageState extends State<SegitigaPage> {
  // Butuh 2 controller untuk menangkap ketikan Alas dan Tinggi
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  
  double? _inputAlas;
  double? _inputTinggi;
  double? _luas;

  void _hitungLuas() {
    if (_alasController.text.isNotEmpty && _tinggiController.text.isNotEmpty) {
      setState(() {
        // Ganti koma jadi titik biar nggak error kalau ngetik desimal
        String inputAlasStr = _alasController.text.replaceAll(',', '.');
        String inputTinggiStr = _tinggiController.text.replaceAll(',', '.');
        
        _inputAlas = double.tryParse(inputAlasStr);
        _inputTinggi = double.tryParse(inputTinggiStr);
        
        if (_inputAlas != null && _inputTinggi != null) {
          // Rumus Luas Segitiga: 1/2 × alas × tinggi
          _luas = 0.5 * _inputAlas! * _inputTinggi!;
        }
      });
    }
  }

  // Fungsi untuk membuang angka .0 di belakang koma (contoh: 10.0 jadi 10)
  String _formatHasil(double angka) {
    if (angka == angka.truncateToDouble()) {
      return angka.toInt().toString();
    }
    return angka.toStringAsFixed(2);
  }

  @override
  void dispose() {
    _alasController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(), // Tutup keyboard saat klik di luar
        child: Column(
          children: [
            // --- BAGIAN ATAS (Biru) ---
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                color: const Color(0xFF2898EE),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Tombol Back
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF07C),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.arrow_back, color: Color(0xFF1B4E75)),
                              ),
                            ),
                          ),
                        ),
                        
                        // Kapsul HITUNG YUK
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF07C),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'HITUNG YUK',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B4E75)),
                          ),
                        ),
                        const SizedBox(height: 10),
                        
                        // Teks LUAS
                        const Text(
                          'LUAS',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFFFFF07C),
                            shadows: [Shadow(offset: Offset(2, 2), blurRadius: 0, color: Colors.black54)],
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Indikator Segitiga
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF07C),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_box_outlined, size: 16, color: Color(0xFF1B4E75)),
                              SizedBox(width: 5),
                              Text('Segitiga', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75))),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // --- KOTAK KUNING UTAMA ---
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 30),
                          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0A5), 
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Row: Gambar & Rumus Penting
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  // Gambar Segitiga pakai CustomPainter
                                  SizedBox(
                                    width: 75,
                                    height: 75,
                                    child: CustomPaint(
                                      painter: TrianglePainter(),
                                    ),
                                  ),
                                  // Kotak Rumus Penting
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF194A70), 
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('RUMUS PENTING', style: TextStyle(color: Color(0xFFFFF07C), fontSize: 10, fontWeight: FontWeight.bold)),
                                        SizedBox(height: 6),
                                        Text('Luas = 1/2 × alas\n× tinggi', style: TextStyle(color: Colors.white, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),

                              // --- Input ALAS ---
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 100, // Biar lebarnya sama kayak label Tinggi
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF194A70),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: const Text('Alas (cm)', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFF07C), fontSize: 13)),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(':', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75), fontSize: 20)),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 70,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF07C),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: TextField(
                                      controller: _alasController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75)),
                                      decoration: const InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.only(bottom: 12)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),

                              // --- Input TINGGI ---
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 100,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF194A70),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: const Text('Tinggi (cm)', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFF07C), fontSize: 13)),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(':', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75), fontSize: 20)),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 70,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF07C),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: TextField(
                                      controller: _tinggiController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B4E75)),
                                      decoration: const InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.only(bottom: 12)),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),

                              // Tombol Mulai Hitung
                              ElevatedButton(
                                onPressed: _hitungLuas,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF194A70), 
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                                ),
                                child: const Text(
                                  'Mulai Hitung',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFF07C), fontSize: 15),
                                ),
                              ),

                              // --- HASIL HITUNGAN ---
                              if (_luas != null) ...[
                                const SizedBox(height: 25),
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF194A70),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      const Text('Luas = 1/2 × alas × tinggi', style: TextStyle(color: Colors.white, fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text('Luas = 1/2 × ${_formatHasil(_inputAlas!)} × ${_formatHasil(_inputTinggi!)}', style: const TextStyle(color: Colors.white, fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Luas = ${_formatHasil(_luas!)} cm²', 
                                        style: const TextStyle(color: Color(0xFFFFF07C), fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ]
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // --- BAGIAN BAWAH (Kuning) ---
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                color: const Color(0xFFFFF0A5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// KODE KHUSUS UNTUK MENGGAMBAR SEGITIGA
// ==========================================
class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Warna untuk isi (fill) segitiga -> Biru
    final paintFill = Paint()
      ..color = const Color(0xFF2898EE)
      ..style = PaintingStyle.fill;
      
    // Warna untuk garis pinggir (border) -> Biru Tua / Hitam
    final paintStroke = Paint()
      ..color = const Color(0xFF1B4E75)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Titik-titik untuk menggambar segitiga
    final path = Path()
      ..moveTo(size.width / 2, 0) // Titik atas tengah
      ..lineTo(size.width, size.height) // Tarik garis ke kanan bawah
      ..lineTo(0, size.height) // Tarik garis ke kiri bawah
      ..close(); // Tutup kembali ke atas

    canvas.drawPath(path, paintFill);
    canvas.drawPath(path, paintStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}