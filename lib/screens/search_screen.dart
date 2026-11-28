import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../models/trip.dart';
import '../services/trip_service.dart';
import 'trips_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String? selectedOrigin;
  String? selectedDestination;
  DateTime? selectedDate;

  final TripService tripService = TripService();

  final List<String> cities = [
    'cairo',
    'alexandria',
    'luxor',
    'aswan',
    'hurghada',
    'sharm_el_sheikh',
  ];

  Future<void> chooseDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2028),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  Future<void> searchTrips() async {
    if (selectedOrigin == null ||
        selectedDestination == null ||
        selectedDate == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('required_field'.tr())));
      return;
    }

    if (selectedOrigin == selectedDestination) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('error_same_city'.tr())));
      return;
    }

    try {
      final List<Trip> allTrips = await tripService.loadTrips();

      final List<Trip> matchingTrips = allTrips.where((trip) {
        final tripDate = DateTime.parse(trip.departureTime);

        return trip.originKey == selectedOrigin &&
            trip.destinationKey == selectedDestination &&
            tripDate.year == selectedDate!.year &&
            tripDate.month == selectedDate!.month &&
            tripDate.day == selectedDate!.day;
      }).toList();

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return TripsScreen(trips: matchingTrips);
          },
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading trips: $error')));
    }
  }

  void toggleLanguage() {
    final newLocale = context.locale.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en');

    context.setLocale(newLocale);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('search_trip'.tr()),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: toggleLanguage,
            child: Text(
              context.locale.languageCode == 'en' ? 'العربية' : 'English',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: selectedOrigin,
              decoration: InputDecoration(
                labelText: 'origin'.tr(),
                border: const OutlineInputBorder(),
              ),
              items: cities.map((city) {
                return DropdownMenuItem(value: city, child: Text(city.tr()));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedOrigin = value;
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: selectedDestination,
              decoration: InputDecoration(
                labelText: 'destination'.tr(),
                border: const OutlineInputBorder(),
              ),
              items: cities.map((city) {
                return DropdownMenuItem(value: city, child: Text(city.tr()));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedDestination = value;
                });
              },
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: chooseDate,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                selectedDate == null
                    ? 'date'.tr()
                    : DateFormat.yMMMd(context.locale.languageCode)
                          .format(selectedDate!),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: searchTrips,
              child: Text('search_trip'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
