import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _angka1Controller = TextEditingController();
  final TextEditingController _angka2Controller = TextEditingController();

  String _hasil = '';
  String _operasiDipilih = '';
  String _errorMessage = '';

  @override
  void dispose() {
    _angka1Controller.dispose();
    _angka2Controller.dispose();
    super.dispose();
  }

  void _hitung(String operasi) {
    setState(() {
      _errorMessage = '';
      _hasil = '';
      _operasiDipilih = operasi;

      // Validasi input kosong
      if (_angka1Controller.text.isEmpty || _angka2Controller.text.isEmpty) {
        _errorMessage = 'Input tidak boleh kosong!';
        return;
      }

      final double? angka1 = double.tryParse(_angka1Controller.text);
      final double? angka2 = double.tryParse(_angka2Controller.text);

      if (angka1 == null || angka2 == null) {
        _errorMessage = 'Masukkan angka yang valid!';
        return;
      }

      double hasil;

      switch (operasi) {
        case '+':
          hasil = angka1 + angka2;
          break;
        case '-':
          hasil = angka1 - angka2;
          break;
        case '×':
          hasil = angka1 * angka2;
          break;
        case '÷':
          // Validasi pembagian dengan nol
          if (angka2 == 0) {
            _errorMessage = 'Tidak bisa membagi dengan nol!';
            return;
          }
          hasil = angka1 / angka2;
          break;
        default:
          return;
      }

      // Tampilkan hasil tanpa desimal jika bilangan bulat
      if (hasil == hasil.truncateToDouble()) {
        _hasil = hasil.toInt().toString();
      } else {
        _hasil = hasil.toStringAsFixed(4).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
      }
    });
  }

  void _reset() {
    setState(() {
      _angka1Controller.clear();
      _angka2Controller.clear();
      _hasil = '';
      _errorMessage = '';
      _operasiDipilih = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F3FF),
      appBar: AppBar(
        title: const Text(
          'Kalkulator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF6C63FF),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _reset,
            tooltip: 'Reset',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              // Display hasil / error
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: _errorMessage.isNotEmpty
                      ? const LinearGradient(
                          colors: [Color(0xFFFF6B6B), Color(0xFFFF8E8E)],
                        )
                      : const LinearGradient(
                          colors: [Color(0xFF6C63FF), Color(0xFF9C8FFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: (_errorMessage.isNotEmpty
                              ? const Color(0xFFFF6B6B)
                              : const Color(0xFF6C63FF))
                          .withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    if (_errorMessage.isNotEmpty) ...[
                      const Icon(Icons.warning_rounded, color: Colors.white, size: 36),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ] else if (_hasil.isNotEmpty) ...[
                      Text(
                        '${_angka1Controller.text} $_operasiDipilih ${_angka2Controller.text}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '= $_hasil',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ] else ...[
                      const Icon(Icons.calculate, color: Colors.white54, size: 36),
                      const SizedBox(height: 8),
                      const Text(
                        'Masukkan angka dan pilih operasi',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Input fields
              _inputField(
                controller: _angka1Controller,
                label: 'Angka Pertama',
                icon: Icons.looks_one_rounded,
              ),

              const SizedBox(height: 16),

              _inputField(
                controller: _angka2Controller,
                label: 'Angka Kedua',
                icon: Icons.looks_two_rounded,
              ),

              const SizedBox(height: 28),

              // Tombol operasi
              const Text(
                'Pilih Operasi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2D2D),
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 2.2,
                children: [
                  _operasiButton('+', 'Tambah', Icons.add),
                  _operasiButton('-', 'Kurang', Icons.remove),
                  _operasiButton('×', 'Kali', Icons.close),
                  _operasiButton('÷', 'Bagi', Icons.percent),
                ],
              ),

              const SizedBox(height: 20),

              // Tombol reset
              OutlinedButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6C63FF),
                  side: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE0DCFF), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2),
        ),
        labelStyle: const TextStyle(color: Colors.grey),
      ),
    );
  }

  Widget _operasiButton(String simbol, String namaOperasi, IconData icon) {
    final bool isActive = _operasiDipilih == simbol && _hasil.isNotEmpty;

    return ElevatedButton(
      onPressed: () => _hitung(simbol),
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? const Color(0xFF6C63FF) : Colors.white,
        foregroundColor: isActive ? Colors.white : const Color(0xFF6C63FF),
        elevation: isActive ? 6 : 2,
        shadowColor: const Color(0xFF6C63FF).withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: isActive ? Colors.transparent : const Color(0xFFE0DCFF),
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            simbol,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Text(
            namaOperasi,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
