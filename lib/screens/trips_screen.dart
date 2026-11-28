import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import 'seat_selection_screen.dart';
import 'passenger_details_screen.dart';

class TripsScreen extends StatefulWidget {
  final List<Trip> trips;

  const TripsScreen({super.key, required this.trips});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  final Map<String, List<int>> bookedSeats = {};

  Future<void> openSeatSelection(Trip trip) async {
    final List<int>? result = await Navigator.push<List<int>>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return SeatSelectionScreen(trip: trip);
        },
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      bookedSeats[trip.tripId] = result;
    });

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return PassengerDetailsScreen(trip: trip, selectedSeats: result);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('available_trips'.tr()), centerTitle: true),
      body: widget.trips.isEmpty
          ? Center(child: Text('no_trips_found'.tr()))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.trips.length,
              itemBuilder: (context, index) {
                final trip = widget.trips[index];

                final departure = DateTime.parse(trip.departureTime);

                final arrival = DateTime.parse(trip.arrivalTime);

                final selected = bookedSeats[trip.tripId];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${trip.originKey.tr()} → ${trip.destinationKey.tr()}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${'departure_time'.tr()}: ${DateFormat('hh:mm a').format(departure)}',
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${'arrival_time'.tr()}: ${DateFormat('hh:mm a').format(arrival)}',
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${'price'.tr()}: ${trip.priceEgp} ${'currency'.tr()}',
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${'remaining_seats'.tr()}: ${trip.availableSeats.length}',
                        ),

                        if (selected != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Your selected seats: ${selected.join(', ')}',
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => openSeatSelection(trip),
                            child: Text('book_now'.tr()),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
