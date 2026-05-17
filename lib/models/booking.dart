class Booking {
  final String destinationName;
  final String destinationPrice;
  final String customerName;
  final String phoneNumber;
  final String date;
  final String ticketCount;
  final String transportMethod;
  final String paymentMethod;

  Booking({
    required this.destinationName,
    required this.destinationPrice,
    required this.customerName,
    required this.phoneNumber,
    required this.date,
    required this.ticketCount,
    required this.transportMethod,
    required this.paymentMethod,
  });
}

// Global list to store bookings
List<Booking> globalBookings = [];
