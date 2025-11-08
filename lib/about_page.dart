import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double logoRadius = 60.0;
    const double logoBorderWidth = 4.0;

    const double bannerHeight = 220.0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- BAGIAN HEADER (BANNER + LOGO) ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                ClipPath(
                  clipper: WaveClipper(),
                  child: Container(
                    height: bannerHeight,

                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/uin.webp'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // 2. Logo Kampus
                Positioned(
                  top: bannerHeight - logoRadius,
                  child: CircleAvatar(
                    radius: logoRadius + logoBorderWidth,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: logoRadius,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: AssetImage(
                        'assets/images/uin-jambi-seeklogo.png',
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // --- BAGIAN KONTEN (DALAM CONTAINER) ---
            const SizedBox(height: logoRadius + 16),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24.0),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).shadowColor.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Judul
                  Text(
                    'Informasi Aplikasi',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                      fontFamily: "Poppins",
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 1. Nama Dosen Pengampu & Mata Kuliah
                  _buildInfoTile(
                    context,
                    icon: Icons.person_pin_rounded,
                    title: 'Dosen Pengampu',
                    subtitle: 'Ahmad Nasukha, S.Hum., M.S.I',
                  ),
                  _buildInfoTile(
                    context,
                    icon: Icons.book_outlined,
                    title: 'Mata Kuliah',
                    subtitle: 'Pemrograman Mobile',
                  ),
                  const Divider(height: 24),

                  // 2. Nama Pengembang
                  _buildInfoTile(
                    context,
                    icon: Icons.code,
                    title: 'Pengembang',
                    subtitle: 'Afrizaldi',
                  ),

                  // 3. Tahun Akademik
                  _buildInfoTile(
                    context,
                    icon: Icons.calendar_today,
                    title: 'Tahun Akademik',
                    subtitle: '2025/2026 - Ganjil',
                  ),

                  const SizedBox(height: 32),

                  // 4. Tombol Kembali ke Beranda
                  ElevatedButton.icon(
                    icon: const Icon(Icons.home_filled),
                    label: const Text('Kembali ke Beranda'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Poppins1",
                      ),
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.indigo, size: 30),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 15, color: Colors.grey[800]),
      ),
    );
  }
}

// --- HELPER CLASS FOR WAVE BANNER ---

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 50);

    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2.2, size.height - 30.0);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    var secondControlPoint = Offset(
      size.width - (size.width / 3.2),
      size.height - 65,
    );
    var secondEndPoint = Offset(size.width, size.height - 40);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
