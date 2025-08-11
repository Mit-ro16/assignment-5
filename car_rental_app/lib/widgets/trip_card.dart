import 'package:flutter/material.dart';
import 'package:car_rental_app/model/trip_model.dart';
class TripCard extends StatelessWidget {
  final Trip trip;

  const TripCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            trip.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          trip.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${trip.location}\n${trip.dateRange}"),
        isThreeLine: true,
        trailing: Chip(
          label: Text(trip.status),
          backgroundColor: trip.isUpcoming ? Colors.green[100] : Colors.grey[300],
        ),
      ),
    );
  }
}
