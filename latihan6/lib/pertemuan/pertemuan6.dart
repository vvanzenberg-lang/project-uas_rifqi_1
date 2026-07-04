import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CheckboxPage extends StatefulWidget {
  @override
  _CheckboxPageState createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage> {
  // --- Form Controllers ---
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _kelasController = TextEditingController();

  // --- Checkbox States ---
  bool _isCheckedSyarat = false;
  String _errorText = '';

  // --- Hobby Checkboxes ---
  Map<String, bool> _hobbies = {
    'Membaca': false,
    'Olahraga': false,
    'Musik': false,
    'Game': false,
    'Traveling': false,
  };

  // --- Form Validation Errors ---
  String _namaError = '';
  String _nimError = '';
  String _kelasError = '';
  String _hobbyError = '';

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _kelasController.dispose();
    super.dispose();
  }

  // --- Fungsi Reset Form ---
  void _resetForm() {
    setState(() {
      _namaController.clear();
      _nimController.clear();
      _kelasController.clear();
      _hobbies.updateAll((key, value) => false);
      _isCheckedSyarat = false;
      _namaError = '';
      _nimError = '';
      _kelasError = '';
      _hobbyError = '';
      _errorText = '';
    });
  }

  // --- Fungsi Validasi dan Submit ---
  void _validateAndSubmit(BuildContext context) {
    setState(() {
      // Reset errors
      _namaError = _namaController.text.trim().isEmpty
          ? 'Nama tidak boleh kosong'
          : '';

      if (_nimController.text.trim().isEmpty) {
        _nimError = 'NIM tidak boleh kosong';
      } else if (_nimController.text.trim().length < 8) {
        _nimError = 'NIM minimal 8 karakter';
      } else {
        _nimError = '';
      }

      _kelasError = _kelasController.text.trim().isEmpty
          ? 'Kelas tidak boleh kosong'
          : '';
      _hobbyError = !_hobbies.values.any((selected) => selected)
          ? 'Pilih minimal 1 hobi'
          : '';
      _errorText = !_isCheckedSyarat
          ? 'Anda harus menyetujui syarat dan ketentuan'
          : '';

      // Jika validasi lolos
      if (_namaError.isEmpty &&
          _nimError.isEmpty &&
          _kelasError.isEmpty &&
          _hobbyError.isEmpty &&
          _isCheckedSyarat) {
        List<String> selectedHobbies = _hobbies.keys
            .where((hobby) => _hobbies[hobby] == true)
            .toList();
        _showSuccessDialog(context, selectedHobbies);
      }
    });
  }

  // --- Dialog Sukses ---
  void _showSuccessDialog(BuildContext context, List<String> hobbies) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 64, color: Colors.green),
              SizedBox(height: 20),
              Text(
                'Pendaftaran Berhasil!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                ),
              ),
              Divider(),
              _buildInfoRow(Icons.person, 'Nama', _namaController.text),
              _buildInfoRow(Icons.numbers, 'NIM', _nimController.text),
              _buildInfoRow(Icons.class_, 'Kelas', _kelasController.text),
              _buildInfoRow(Icons.favorite, 'Hobi', hobbies.join(', ')),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _resetForm();
                  Fluttertoast.showToast(
                    msg: 'Pendaftaran Berhasil Disimpan!!',
                    gravity: ToastGravity.TOP,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  minimumSize: Size(double.infinity, 45),
                ),
                child: Text('OK', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue.shade600),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 10, color: Colors.grey)),
              Text(
                value,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.lightGreenAccent,
        title: Text(
          'Form dengan Checkbox',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            // Card Data Diri
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildTextField(
                      _namaController,
                      'Nama Lengkap',
                      Icons.person_outline,
                      _namaError,
                    ),
                    SizedBox(height: 16),
                    _buildTextField(
                      _nimController,
                      'NIM',
                      Icons.numbers,
                      _nimError,
                      isNumber: true,
                    ),
                    SizedBox(height: 16),
                    _buildTextField(
                      _kelasController,
                      'Kelas',
                      Icons.class_,
                      _kelasError,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // Card Hobi
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pilih Hobi (Minimal 1)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    GridView.count(
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                      physics: NeverScrollableScrollPhysics(),
                      children: _hobbies.keys.map((hobby) {
                        return CheckboxListTile(
                          title: Text(hobby, style: TextStyle(fontSize: 14)),
                          value: _hobbies[hobby],
                          onChanged: (val) =>
                              setState(() => _hobbies[hobby] = val!),
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      }).toList(),
                    ),
                    if (_hobbyError.isNotEmpty)
                      Text(
                        _hobbyError,
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // Persetujuan
            CheckboxListTile(
              title: Text(
                "Saya menyetujui syarat dan ketentuan",
                style: TextStyle(fontSize: 14),
              ),
              value: _isCheckedSyarat,
              onChanged: (val) => setState(() => _isCheckedSyarat = val!),
              activeColor: Colors.green,
            ),
            if (_errorText.isNotEmpty)
              Text(
                _errorText,
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            SizedBox(height: 24),
            // Tombol Submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _validateAndSubmit(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'DAFTAR SEKARANG',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
    String error, {
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        errorText: error.isEmpty ? null : error,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}