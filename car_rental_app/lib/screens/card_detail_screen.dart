// lib/screens/card_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../assets/images_class.dart';

import 'package:car_rental_app/bloc/card_details/cad_details_event.dart';
import 'package:car_rental_app/bloc/card_details/card_detail_state.dart';
import 'package:car_rental_app/bloc/card_details/card_details_bloc.dart';
import 'trip_details_screen.dart';

class CardDetailScreen extends StatelessWidget {
  const CardDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(ImagesClass.cardetails),
              const SizedBox(height: 20),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "About this car",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Divider(indent: 20, endIndent: 300),
              const SizedBox(height: 10),
              Container(
                alignment: Alignment.centerLeft,
                child: Column(
                  children: [
                    Text(
                      "Year",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: const Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "2023",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  " Features",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              BlocBuilder<CardDetailBloc, CardDetailState>(
                builder: (context, state) {
                  final features = [
                    "Automatic Transmission",
                    "Leather Seats",
                    "Navigation System",
                    "Premium Sound System",
                  ];

                  return Column(
                    children: List.generate(features.length, (index) {
                      return Row(
                        children: [
                          Checkbox(
                            value: state.features.length > index
                                ? state.features[index]
                                : false,
                            onChanged: (_) {
                              context.read<CardDetailBloc>().add(
                                ToggleFeatureEvent(index),
                              );
                            },
                          ),
                          const SizedBox(width: 5),
                          Text(
                            features[index],
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      );
                    }),
                  );
                },
              ),
              const SizedBox(height: 10),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Rental Terms",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Minimum rental age: 25 years. Security deposit required: 500. Mileage limit: 150 miles per day. Additional miles charged at per mile.",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Pricing",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Divider(indent: 20, endIndent: 300),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(193, 252, 74, 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const TripDetailScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Book Now",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
