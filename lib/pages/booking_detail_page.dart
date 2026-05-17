import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingDetailPage extends StatelessWidget {
  final Booking booking;

  const BookingDetailPage({Key? key, required this.booking}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Pemesanan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                    "Tiket Wisata",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF142A5C)),
                  ),
                ),
                Divider(height: 30, thickness: 2),
                _buildDetailRow("Destinasi", booking.destinationName),
                SizedBox(height: 10),
                _buildDetailRow("Nama Pemesan", booking.customerName),
                SizedBox(height: 10),
                _buildDetailRow("No Telepon", booking.phoneNumber),
                SizedBox(height: 10),
                _buildDetailRow("Tanggal", booking.date),
                SizedBox(height: 10),
                _buildDetailRow("Jumlah Tiket", booking.ticketCount),
                SizedBox(height: 10),
                _buildDetailRow("Metode Transportasi", booking.transportMethod),
                SizedBox(height: 10),
                _buildDetailRow("Metode Pembayaran", booking.paymentMethod),
                SizedBox(height: 10),
                _buildDetailRow("Total Harga", _calculateTotalPrice(booking.destinationPrice, booking.ticketCount)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
        SizedBox(width: 20),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  String _calculateTotalPrice(String priceString, String ticketCountString) {
    try {
      // Remove 'Rp ' and '.' then parse
      String cleanPrice = priceString.replaceAll(RegExp(r'[^0-9]'), '');
      int price = int.parse(cleanPrice);
      int count = int.parse(ticketCountString);
      int total = price * count;
      // Format back to Rp
      return "Rp ${total.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";
    } catch (e) {
      return priceString; // fallback
    }
  }
}
