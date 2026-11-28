import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

import '../models/trip.dart';

class TripService {
  Future<List<Trip>> loadTrips() async {
    final String response = await rootBundle.loadString(
      'assets/data/trips_demo.json',
    );

    final List<dynamic> data = jsonDecode(response);

    return data.map((json) {
      return Trip.fromJson(json);
    }).toList();
  }

  Future<void> updateDemoDates() async {
    debugPrint(
      'Demo dates will be updated in the JSON file before running the app.',
    );
  }
}
