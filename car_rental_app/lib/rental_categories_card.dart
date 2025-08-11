import 'package:car_rental_app/screens/card_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RentalCategoriesCard extends StatelessWidget {
  final String carType;
  final String imagePath;
  final String descrption;

  const RentalCategoriesCard({
    super.key,
    required this.carType,
    required this.imagePath,
    required this.descrption,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => CardDetailScreen())),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 10),
          Text(
            carType,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            descrption,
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
