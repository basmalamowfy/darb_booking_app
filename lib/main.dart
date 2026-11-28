import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import 'services/trip_service.dart';
import 'screens/search_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Darb',

      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: const SearchScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('app_title'.tr()),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              if (context.locale.languageCode == 'en') {
                context.setLocale(const Locale('ar'));
              } else {
                context.setLocale(const Locale('en'));
              }
            },
            child: Text('language_toggle'.tr()),
          ),
        ],
      ),

      body: Center(
        child: Text('search_trip'.tr(), style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}

class TestTrips extends StatefulWidget {
  const TestTrips({super.key});

  @override
  State<TestTrips> createState() => _TestTripsState();
}

class _TestTripsState extends State<TestTrips> {
  final TripService tripService = TripService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: tripService.loadTrips(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        return Text('Number of trips: ${snapshot.data!.length}');
      },
    );
  }
}
