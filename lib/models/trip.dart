class Trip {
  final String tripId;
  final String origin;
  final String originKey;
  final String destination;
  final String destinationKey;
  final String departureTime;
  final String arrivalTime;
  final int durationMinutes;
  final String busClass;
  final int priceEgp;
  final int totalSeats;
  final List<int> availableSeats;
  Trip({
    required this.tripId,
    required this.origin,
    required this.originKey,
    required this.destination,
    required this.destinationKey,
    required this.departureTime,
    required this.arrivalTime,
    required this.durationMinutes,
    required this.busClass,
    required this.priceEgp,
    required this.totalSeats,
    required this.availableSeats,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      tripId: json['trip_id'],
      origin: json['origin'],
      originKey: json['origin_key'],
      destination: json['destination'],
      destinationKey: json['destination_key'],
      departureTime: json['departure_time'],
      arrivalTime: json['arrival_time'],
      durationMinutes: json['duration_minutes'],
      busClass: json['bus_class'],
      priceEgp: json['price_egp'],
      totalSeats: json['total_seats'],
      availableSeats: List<int>.from(json['available_seats']),
    );
  }
}
