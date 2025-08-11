import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:car_rental_app/bloc/trip_bloc.dart';
import 'package:car_rental_app/bloc/trip_event.dart';
import 'package:car_rental_app/bloc/trip_state.dart';
import 'package:car_rental_app/model/trip_model.dart';
import 'package:google_fonts/google_fonts.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripBloc()..add(LoadTripsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            " Trips",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: BlocBuilder<TripBloc, TripState>(
          builder: (context, state) {
            if (state is TripLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is TripLoadedState) {
              final upcomingTrips = state.trips
                  .where((trip) => trip.isUpcoming)
                  .toList();
              final pastTrips = state.trips
                  .where((trip) => !trip.isUpcoming)
                  .toList();

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (upcomingTrips.isNotEmpty) ...[
                      Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          "Upcoming",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: upcomingTrips.length,
                        itemBuilder: (context, index) {
                          final trip = upcomingTrips[index];
                          return _buildTripCard(trip);
                        },
                      ),
                    ],

                    if (pastTrips.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          "Past Trips",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: pastTrips.length,
                        itemBuilder: (context, index) {
                          final trip = pastTrips[index];
                          return _buildTripCard(trip);
                        },
                      ),
                    ],
                  ],
                ),
              );
            } else if (state is TripErrorState) {
              return Center(child: Text("Error: ${state.message}"));
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  Widget _buildTripCard(Trip trip) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
        subtitle: Text("${trip.dateRange}\n${trip.location}"),
        trailing: Text(
          trip.status,
          style: TextStyle(
            color: trip.isUpcoming ? Colors.green : Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
