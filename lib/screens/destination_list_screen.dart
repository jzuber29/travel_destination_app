import 'package:flutter/material.dart';
import '../models/destination.dart';
import '../widgets/destination_card.dart';
import 'destination_detail_screen.dart';

class DestinationListScreen extends StatelessWidget {
  const DestinationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Destination> destinations = [
      Destination(
        name: 'Paris',
        country: 'France',
        imageUrl: 'https://picsum.photos/id/1015/400/250',
        description:
            'The city of lights, known for its art, culture, and the iconic Eiffel Tower.',
      ),
      Destination(
        name: 'Kyoto',
        country: 'Japan',
        imageUrl: 'https://picsum.photos/id/1025/400/250',
        description:
            'Home to temples, gardens, and traditional Japanese culture.',
      ),
      Destination(
        name: 'New York',
        country: 'USA',
        imageUrl: 'https://picsum.photos/id/1011/400/250',
        description:
            'A bustling city that never sleeps, filled with skyscrapers and life.',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Destinations"),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return DestinationCard(
            destination: destination,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (ctx) => DestinationDetailScreen(destination: destination),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
