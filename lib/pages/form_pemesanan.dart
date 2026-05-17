import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingPage extends StatefulWidget {
  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _ticketCountController = TextEditingController();

  String? _selectedTransport = 'Pesawat';
  String? _selectedPayment = 'Transfer Bank';

  final List<String> _transportOptions = ['Pesawat', 'Kereta Api', 'Bus', 'Kapal Laut', 'Kendaraan Pribadi'];
  final List<String> _paymentOptions = ['Transfer Bank', 'Kartu Kredit', 'E-Wallet (OVO/Dana/GoPay)', 'Virtual Account', 'Bayar di Tempat'];

  @override
  void dispose() {
    _dateController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _ticketCountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          "Pemesanan Tiket",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image/Info area could go here
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xFF142A5C),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.confirmation_number, color: Colors.white, size: 40),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Lengkapi Data Anda",
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Pastikan data yang dimasukkan sesuai dengan identitas asli.",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Informasi Pemesan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF142A5C))),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: _nameController,
                      label: "Nama Lengkap",
                      icon: Icons.person,
                      validatorMessage: "Nama tidak boleh kosong",
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: _phoneController,
                      label: "No Telepon",
                      icon: Icons.phone,
                      inputType: TextInputType.phone,
                      validatorMessage: "No telepon tidak boleh kosong",
                    ),
                    
                    const SizedBox(height: 25),
                    const Text("Detail Perjalanan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF142A5C))),
                    const SizedBox(height: 15),
                    _buildDateField(),
                    const SizedBox(height: 15),
                    _buildTextField(
                      controller: _ticketCountController,
                      label: "Jumlah Tiket",
                      icon: Icons.group,
                      inputType: TextInputType.number,
                      validatorMessage: "Jumlah tiket tidak boleh kosong",
                    ),

                    const SizedBox(height: 25),
                    const Text("Transportasi & Pembayaran", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF142A5C))),
                    const SizedBox(height: 15),
                    _buildDropdownField(
                      label: "Metode Transportasi",
                      icon: Icons.directions_car,
                      value: _selectedTransport,
                      items: _transportOptions,
                      onChanged: (val) => setState(() => _selectedTransport = val),
                    ),
                    const SizedBox(height: 15),
                    _buildDropdownField(
                      label: "Metode Pembayaran",
                      icon: Icons.payment,
                      value: _selectedPayment,
                      items: _paymentOptions,
                      onChanged: (val) => setState(() => _selectedPayment = val),
                    ),

                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B35),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: _submitBooking,
                        child: const Text(
                          "Konfirmasi Pemesanan", 
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
    required String validatorMessage,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFFFF6B35)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFF6B35), width: 2),
        ),
      ),
      validator: (value) => (value == null || value.isEmpty) ? validatorMessage : null,
    );
  }

  Widget _buildDateField() {
    return TextFormField(
      controller: _dateController,
      readOnly: true,
      decoration: InputDecoration(
        labelText: "Tanggal Keberangkatan",
        prefixIcon: const Icon(Icons.calendar_month, color: Color(0xFFFF6B35)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFF6B35), width: 2),
        ),
      ),
      validator: (value) => (value == null || value.isEmpty) ? "Tanggal tidak boleh kosong" : null,
      onTap: () async {
        DateTime? date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFFFF6B35), // header background color
                  onPrimary: Colors.white, // header text color
                  onSurface: Colors.black, // body text color
                ),
              ),
              child: child!,
            );
          },
        );
        if (date != null) {
          setState(() {
            _dateController.text = "${date.day}/${date.month}/${date.year}";
          });
        }
      },
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFFFF6B35)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFF6B35), width: 2),
        ),
      ),
    );
  }

  void _submitBooking() {
    if (_formKey.currentState!.validate()) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, String>?;
      String destinationName = args?['title'] ?? 'Destinasi Tidak Diketahui';
      String destinationPrice = args?['price'] ?? 'Rp 0';

      final booking = Booking(
        destinationName: destinationName,
        destinationPrice: destinationPrice,
        customerName: _nameController.text,
        phoneNumber: _phoneController.text,
        date: _dateController.text,
        ticketCount: _ticketCountController.text,
        transportMethod: _selectedTransport ?? 'Tidak Dipilih',
        paymentMethod: _selectedPayment ?? 'Tidak Dipilih',
      );

      globalBookings.add(booking);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pemesanan Berhasil!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context); // Kembali ke halaman sebelumnya
    }
  }
}
