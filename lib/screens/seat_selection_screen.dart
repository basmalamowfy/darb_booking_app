import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';

class SeatSelectionScreen extends StatefulWidget {
  final Trip trip;

  const SeatSelectionScreen({super.key, required this.trip});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final List<int> selectedSeats = [];

  void toggleSeat(int seatNumber) {
    if (!widget.trip.availableSeats.contains(seatNumber)) {
      return;
    }

    setState(() {
      if (selectedSeats.contains(seatNumber)) {
        selectedSeats.remove(seatNumber);
      } else if (selectedSeats.length < 4) {
        selectedSeats.add(seatNumber);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('error_select_seat'.tr())));
      }
    });
  }

  void continueBooking() {
    if (selectedSeats.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('error_select_seat'.tr())));
      return;
    }

    Navigator.pop(context, selectedSeats);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('seat_selection'.tr()), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const SizedBox(height: 16),

            const Icon(Icons.directions_bus, size: 55),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegend(Colors.green, 'seat_available'.tr()),
                const SizedBox(width: 20),
                _buildLegend(Colors.grey, 'seat_unavailable'.tr()),
                const SizedBox(width: 20),
                _buildLegend(Colors.blue, 'seat_selected'.tr()),
              ],
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.builder(
                itemCount: widget.trip.totalSeats,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),

                itemBuilder: (context, index) {
                  final seatNumber = index + 1;

                  final isAvailable = widget.trip.availableSeats.contains(
                    seatNumber,
                  );

                  final isSelected = selectedSeats.contains(seatNumber);

                  return GestureDetector(
                    onTap: () => toggleSeat(seatNumber),

                    child: Container(
                      decoration: BoxDecoration(
                        color: !isAvailable
                            ? Colors.grey
                            : isSelected
                            ? Colors.blue
                            : Colors.green,

                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Center(
                        child: Text(
                          '$seatNumber',

                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '${'seats_selected'.tr()}: ${selectedSeats.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: continueBooking,
                child: Text('next'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 15,
          height: 15,

          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),

        const SizedBox(width: 5),

        Text(label),
      ],
    );
  }
}
