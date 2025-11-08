import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import 'feedback_service.dart';
import 'theme_service.dart';
import 'slide_route.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final feedbackService = FeedbackService();
    final themeService = ThemeService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kuisioner Kepuasan Mahasiswa'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 30),

            //  Header: Logo & Nama Aplikasi
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10.0,
                        spreadRadius: 1.0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const FlutterLogo(size: 80),
                ),

                const SizedBox(height: 28),
                Text(
                  'Aplikasi Kuisioner',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                    fontFamily: 'Poppins',
                    fontSize: 26,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 64),

            // --- 3.TOGGLE DARK MODE
            AnimatedBuilder(
              animation: themeService,
              builder: (context, child) {
                return SwitchListTile(
                  title: const Text('Toggle Dark Mode'),
                  secondary: Icon(
                    themeService.isDarkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  value: themeService.isDarkMode, // <-- Ambil status
                  onChanged: (bool value) {
                    themeService.toggleTheme(); // <-- Panggil fungsi toggle
                  },
                );
              },
            ),

            // Navigation
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Navigation Formulir Feedback
                  ElevatedButton.icon(
                    icon: const Icon(Icons.edit_document),
                    label: const Text('Isi Formulir Feedback'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontFamily: "Poppins",
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        SlideRightRoute(page: const FeedbackFormPage()),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // 2. Navigation Daftar Feedback
                  ElevatedButton.icon(
                    icon: const Icon(Icons.view_list),
                    label: const Text('Lihat Daftar Feedback'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontFamily: "Poppins",
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        SlideRightRoute(
                          page: FeedbackListPage(
                            listData: feedbackService.getAllFeedback(),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // 3. Navigation About Us
                  ElevatedButton.icon(
                    icon: const Icon(Icons.info_outline),
                    label: const Text('Tentang Aplikasi'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontFamily: "Poppins",
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        SlideRightRoute(page: const AboutPage()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const Spacer(),
            // Text Motivasi
            Container(
              padding: const EdgeInsets.only(top: 20),
              child: Text(
                '“Coding adalah seni memecahkan masalah dengan logika dan kreativitas.”',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[700],
                  fontFamily: "Poppins1",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
