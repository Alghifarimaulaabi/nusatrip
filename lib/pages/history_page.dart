import 'package:flutter/material.dart';
import '../models/booking.dart';
import 'booking_detail_page.dart';

class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Riwayat Pemesanan"),
        automaticallyImplyLeading: false, // remove back button if in bottom nav
      ),
      body: globalBookings.isEmpty
          ? Center(
              child: Text("Belum ada riwayat pemesanan"),
            )
          : ListView.builder(
              itemCount: globalBookings.length,
              itemBuilder: (context, index) {
                final booking = globalBookings[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(booking.destinationName),
                    subtitle: Text("Tanggal: ${booking.date} | Tiket: ${booking.ticketCount}"),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookingDetailPage(booking: booking),
                        ),
                      ).then((_) {
                        // Refresh in case we need to (not really needed unless we add delete, but good practice)
                        setState(() {});
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
