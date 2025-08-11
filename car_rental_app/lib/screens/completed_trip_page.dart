import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/trip_bloc.dart';
import '../bloc/trip_event.dart';
import '../bloc/trip_state.dart';

class CompletedTripPage extends StatelessWidget {
  const CompletedTripPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripBloc()..add(LoadTripsEvent()),
      child: BlocConsumer<TripBloc, TripState>(
        listener: (context, state) {
          if (state is TripErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is TripLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TripLoadedState) {
            final completedTrips = state.trips
                .where((trip) => !trip.isUpcoming)
                .toList();

            if (completedTrips.isEmpty) {
              return const Center(
                child: Text(
                  "No completed trips yet",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              );
            }

            return ListView.builder(
              itemCount: completedTrips.length,
              itemBuilder: (context, index) {
                final trip = completedTrips[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.asset(
                      trip.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(trip.title),
                    subtitle: Text("${trip.dateRange} • ${trip.location}"),
                    trailing: Text(
                      trip.status,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                );
              },
            );
          } else if (state is TripErrorState) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
