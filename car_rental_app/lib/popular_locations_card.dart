import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PopularLocationsCard extends StatelessWidget {
  final String locationName;
  final String imagePath;
  final String from;

  const PopularLocationsCard({
    super.key,
    required this.locationName,
    required this.imagePath,
    required this.from,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),

          const SizedBox(height: 8),
          Text(
            locationName,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            from,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: const Color.fromRGBO(97, 138, 97, 1),
            ),
          ),
        ],
      ),
    );
  }
}
