import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'model/feedback_item.dart';
import 'feedback_list_page.dart';
import 'feedback_service.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  _FeedbackFormPageState createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  // GlobalKey untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk text field
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();

  final List<String> _listFakultas = [
    'Ilmu Tarbiyah dan Keguruan',
    'Sains dan Teknologi',
    'Syariah',
    'Adab dan Humanoria',
    'Ekonomi dan Bisnis Islam',
    'Dakwah',
    'Kedokteran',
  ];

  final Map<String, bool> _mapFasilitas = {
    'Laboratorium Komputer': false,
    'Perpustakaan': false,
    'Kantin': false,
    'Area Parkir': false,
    'Koneksi Wi-Fi': false,
  };

  // Variabel untuk menyimpan state
  String? _selectedFakultas;
  double _nilaiKepuasan = 3.0;
  String _jenisFeedback = 'Saran';
  bool _setujuSyarat = false;

  // Method untuk menampilkan AlertDialog
  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Syarat & Ketentuan'),
          content: const Text(
            'Anda harus menyetujui Syarat & Ketentuan untuk dapat menyimpan feedback.',
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // Method untuk memproses dan menyimpan data
  void _simpanFeedback() {
    if (!_setujuSyarat) {
      _showConfirmationDialog();
      return;
    }

    if (_formKey.currentState!.validate()) {
      final List<String> fasilitasTerpilih = [];
      _mapFasilitas.forEach((fasilitas, isChecked) {
        if (isChecked) {
          fasilitasTerpilih.add(fasilitas);
        }
      });

      final feedbackItem = FeedbackItem(
        nama: _namaController.text,
        nim: _nimController.text,
        fakultas: _selectedFakultas!,
        fasilitas: fasilitasTerpilih,
        nilaiKepuasan: _nilaiKepuasan,
        jenisFeedback: _jenisFeedback,
        setujuSyarat: _setujuSyarat,
      );

      final feedbackService = FeedbackService();

      feedbackService.addFeedback(feedbackItem);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              FeedbackListPage(listData: feedbackService.getAllFeedback()),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FeedbackListPage(listData: [feedbackItem]),
        ),
      );
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulir Feedback'),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Nama Mahasiswa (TextField)
                _buildSectionTitle('Profil Mahasiswa'),
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Mahasiswa',
                    hintText: 'Masukkan nama lengkap Anda',
                    helperText: '',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 2. NIM (TextField - Number)
                TextFormField(
                  controller: _nimController,
                  decoration: const InputDecoration(
                    labelText: 'NIM (Nomor Induk Mahasiswa)',
                    hintText: 'Masukkan NIM Anda',
                    helperText: '',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'NIM tidak boleh kosong';
                    }
                    if (value.length < 8) {
                      return 'NIM minimal 8 digit';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 3. Fakultas (DropdownButtonFormField)
                DropdownButtonFormField<String>(
                  initialValue: _selectedFakultas,
                  decoration: const InputDecoration(
                    labelText: 'Fakultas',
                    helperText: '',
                    border: OutlineInputBorder(),
                  ),
                  hint: const Text('Pilih Fakultas Anda'),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedFakultas = newValue;
                    });
                  },
                  items: _listFakultas.map<DropdownMenuItem<String>>((
                    String value,
                  ) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Silakan pilih fakultas';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // 4. Fasilitas yang Dinilai (CheckboxListTile)
                _buildSectionTitle('Fasilitas yang Dinilai'),
                const Text(
                  'Bisa lebih dari satu:',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                Column(
                  children: _mapFasilitas.keys.map((String key) {
                    return CheckboxListTile(
                      title: Text(key),
                      value: _mapFasilitas[key],
                      onChanged: (bool? value) {
                        setState(() {
                          _mapFasilitas[key] = value!;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      dense: true,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // 5. Nilai Kepuasan (Slider)
                _buildSectionTitle('Nilai Kepuasan (Skala 1-5)'),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Text(
                        '1',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Expanded(
                        child: Slider(
                          value: _nilaiKepuasan,
                          min: 1,
                          max: 5,
                          divisions: 4, // 4 pembagi
                          label: _nilaiKepuasan.round().toString(),
                          onChanged: (double value) {
                            setState(() {
                              _nilaiKepuasan = value;
                            });
                          },
                        ),
                      ),
                      const Text(
                        '5',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Text(
                    'Nilai: ${_nilaiKepuasan.round()}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 24),

                // 6. Jenis Feedback (RadioListTile)
                _buildSectionTitle('Jenis Feedback'),
                RadioListTile<String>(
                  title: const Text('Saran'),
                  value: 'Saran',
                  groupValue: _jenisFeedback,
                  onChanged: (String? value) {
                    setState(() {
                      _jenisFeedback = value!;
                    });
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Keluhan'),
                  value: 'Keluhan',
                  groupValue: _jenisFeedback,
                  onChanged: (String? value) {
                    setState(() {
                      _jenisFeedback = value!;
                    });
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Apresiasi'),
                  value: 'Apresiasi',
                  groupValue: _jenisFeedback,
                  onChanged: (String? value) {
                    setState(() {
                      _jenisFeedback = value!;
                    });
                  },
                ),
                const SizedBox(height: 24),

                // 7. Setuju Syarat & Ketentuan (Switch)
                _buildSectionTitle('Konfirmasi'),
                SwitchListTile(
                  title: const Text('Setuju Syarat & Ketentuan'),
                  subtitle: const Text('Harus aktif sebelum menyimpan'),
                  value: _setujuSyarat,
                  onChanged: (bool value) {
                    setState(() {
                      _setujuSyarat = value;
                    });
                  },
                  activeThumbColor: Colors.indigo,
                ),
                const SizedBox(height: 32),

                // 8. Tombol "Simpan Feedback" (ElevatedButton)
                Center(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan Feedback'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 16,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    onPressed: _simpanFeedback, // Panggil method simpan
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.indigo,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
