import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';

class BookingSummaryScreen extends StatefulWidget {
  final Trip trip;
  final List<int> selectedSeats;

  final String passengerName;
  final String phone;
  final String email;
  final String nationalId;

  const BookingSummaryScreen({
    super.key,
    required this.trip,
    required this.selectedSeats,
    required this.passengerName,
    required this.phone,
    required this.email,
    required this.nationalId,
  });

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  bool isConfirmed = false;

  int get totalPrice => widget.trip.priceEgp * widget.selectedSeats.length;

  void confirmBooking() {
    setState(() {
      isConfirmed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final departure = DateTime.parse(widget.trip.departureTime);
    final arrival = DateTime.parse(widget.trip.arrivalTime);

    return Scaffold(
      appBar: AppBar(title: Text('booking_summary'.tr()), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.receipt_long, size: 65, color: Colors.blue),

            const SizedBox(height: 20),

            Text(
              'trip_details'.tr(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.trip.originKey.tr()} → ${widget.trip.destinationKey.tr()}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      '${'departure_time'.tr()}: ${DateFormat('hh:mm a').format(departure)}',
                    ),

                    Text(
                      '${'arrival_time'.tr()}: ${DateFormat('hh:mm a').format(arrival)}',
                    ),

                    Text(
                      '${'price'.tr()}: ${widget.trip.priceEgp} ${'currency'.tr()}',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'passenger_details'.tr(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${'name'.tr()}: ${widget.passengerName}'),
                    const SizedBox(height: 8),

                    Text('${'phone'.tr()}: ${widget.phone}'),
                    const SizedBox(height: 8),

                    Text('${'email'.tr()}: ${widget.email}'),
                    const SizedBox(height: 8),

                    Text('${'national_id'.tr()}: ${widget.nationalId}'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'selected_seats'.tr(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: widget.selectedSeats.map((seat) {
                return Chip(
                  label: Text('${'seat'.tr()} $seat'),
                  avatar: const Icon(Icons.event_seat),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.blue.withValues(alpha: 0.08),

              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [
                    Text(
                      '${'total_price'.tr()}:',
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '$totalPrice ${'currency'.tr()}',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,

                width: isConfirmed ? 180 : double.infinity,
                height: 55,

                decoration: BoxDecoration(
                  color: isConfirmed ? Colors.green : Colors.blue,
                  borderRadius: BorderRadius.circular(isConfirmed ? 30 : 12),
                ),

                child: Material(
                  color: Colors.transparent,

                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),

                    onTap: isConfirmed ? null : confirmBooking,

                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),

                        child: isConfirmed
                            ? Row(
                                key: const ValueKey('success'),
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'success'.tr(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                'confirm_booking'.tr(),
                                key: const ValueKey('confirm'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
