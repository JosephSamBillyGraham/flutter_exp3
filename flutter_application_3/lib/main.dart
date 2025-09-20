import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

// Represents a travel destination with its details.
class Destination {
  final String location;
  final double avgCost;
  final int durationDays;
  final String imageUrl;

  const Destination(
      {required this.location,
      required this.avgCost,
      required this.durationDays,
      required this.imageUrl});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // A list of travel destinations to be displayed.
  // NOW CONTAINS 10 LOCATIONS
  static const List<Destination> destinationList = [
    Destination(
        location: "Paris",
        avgCost: 2500,
        durationDays: 7,
        imageUrl: 'assets/images/peopleinparis.jpg'),
    Destination(
        location: "Kyoto",
        avgCost: 1800,
        durationDays: 5,
        imageUrl: 'assets/images/kyoto.jpg'),
    Destination(
        location: "New York",
        avgCost: 3200,
        durationDays: 6,
        imageUrl: 'assets/images/newyork.jpg'),
    Destination(
        location: "Santorini",
        avgCost: 2100,
        durationDays: 4,
        imageUrl: 'assets/images/santorini.jpg'),
    Destination(
        location: "Machu Picchu",
        avgCost: 2800,
        durationDays: 8,
        imageUrl: 'assets/images/machupicchu.jpg'),
    // NEW LOCATIONS ADDED BELOW
    Destination(
        location: "Rome",
        avgCost: 2300,
        durationDays: 7,
        imageUrl: 'assets/images/rome.jpg'),
    Destination(
        location: "Sydney",
        avgCost: 3500,
        durationDays: 10,
        imageUrl: 'assets/images/sydney.jpg'),
    Destination(
        location: "Cairo",
        avgCost: 1500,
        durationDays: 6,
        imageUrl: 'assets/images/cairo.jpg'),
    Destination(
        location: "Rio de Janeiro",
        avgCost: 2000,
        durationDays: 5,
        imageUrl: 'assets/images/rio.jpg'),
    Destination(
        location: "Banff",
        avgCost: 2600,
        durationDays: 7,
        imageUrl: 'assets/images/banff.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final priceFormat =
        NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);

    return MaterialApp(
        title: "Travel Destination Explorer",
        home: Scaffold(
            appBar: AppBar(
              title: const Text('Travel Planner'),
              backgroundColor: Colors.blueGrey[800],
              foregroundColor: Colors.white,
              centerTitle: true,
            ),
            body: ListView.builder(
              itemCount: destinationList.length,
              itemBuilder: (context, index) {
                final destination = destinationList[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  elevation: 2,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        destination.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(destination.location,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "Avg Cost: ${priceFormat.format(destination.avgCost)}, Duration: ${destination.durationDays} days"),
                    trailing: TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: Colors.teal[600],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            )),
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                    title:
                                        const Text("Booking Confirmation"),
                                    content: Text(
                                        "Your trip to ${destination.location} is being planned!"),
                                    actions: [
                                      TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text("OK"))
                                    ],
                                  ));
                        },
                        child: const Text("Book Trip")),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            "${destination.location} added to your wishlist"),
                        duration: const Duration(seconds: 2),
                      ));
                    },
                  ),
                );
              },
            )));
  }
}