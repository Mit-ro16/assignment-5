import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../assets/images_class.dart';
import 'package:car_rental_app/bloc/rate_trip/rate_trip_bloc.dart';
import 'package:car_rental_app/bloc/rate_trip/rate_trip_event.dart';
import 'package:car_rental_app/bloc/rate_trip/rate_trip_state.dart';

class RateYourTripPage extends StatelessWidget {
  final String hostName;
  final String carImagePath;
  const RateYourTripPage({
    super.key,
    required this.hostName,
    required this.carImagePath,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return BlocProvider(
      create: (_) => RateTripBloc(),
      child: BlocConsumer<RateTripBloc, RateTripState>(
        listener: (context, state) {
          if (state.submitted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Review submitted')));
            Navigator.of(context).pop();
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.close, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(
                "Rate your trip",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              backgroundColor: Colors.white,
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "How was your rental with $hostName?",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    alignment: Alignment.center,
                    child: Image.asset(
                      ImagesClass.rateTrip,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Overall, how would you rate your experience?",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    children: List.generate(5, (index) {
                      final star = index + 1;
                      return ChoiceChip(
                        label: Text("$star star${star > 1 ? 's' : ''}"),
                        selected: state.selectedStars == star,
                        onSelected: (_) => context.read<RateTripBloc>().add(
                          SelectStarEvent(star),
                        ),
                        selectedColor: Colors.blue.shade100,
                        labelStyle: TextStyle(
                          color: state.selectedStars == star
                              ? Colors.blue
                              : Colors.black,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: controller,
                    maxLines: 5,
                    onChanged: (v) =>
                        context.read<RateTripBloc>().add(ReviewChangedEvent(v)),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      onPressed: state.submitting
                          ? null
                          : () => context.read<RateTripBloc>().add(
                              SubmitReviewEvent(),
                            ),
                      child: state.submitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Submit",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
