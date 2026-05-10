class Booking {
  final String destinationName;
  final String destinationPrice;
  final String customerName;
  final String phoneNumber;
  final String date;
  final String ticketCount;

  Booking({
    required this.destinationName,
    required this.destinationPrice,
    required this.customerName,
    required this.phoneNumber,
    required this.date,
    required this.ticketCount,
  });
}

// Global list to store bookings
List<Booking> globalBookings = [];
