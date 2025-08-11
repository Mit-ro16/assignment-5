import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:car_rental_app/assets/images_class.dart';
import 'package:car_rental_app/widgets/extra_item.dart';
import 'package:car_rental_app/widgets/location_row.dart';
import 'package:car_rental_app/widgets/rental_date_time.dart';

class YourTripDetailsScreen extends StatelessWidget {
  final String pickupLocation;
  final String dropoffLocation;
  final String pickupDate;
  final String pickupTime;
  final String dropoffDate;
  final String dropoffTime;

  const YourTripDetailsScreen({
    super.key,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.pickupDate,
    required this.pickupTime,
    required this.dropoffDate,
    required this.dropoffTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Your Trip",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Rental dates",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),
              Divider(color: Colors.grey.shade300, thickness: 1),
              const SizedBox(height: 15),
              Container(
                alignment: Alignment.centerLeft,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RentalDateColumn(
                      label: "Pick-up",
                      date: pickupDate,
                      time: pickupTime,
                    ),
                    RentalDateColumn(
                      label: "Drop-off",
                      date: dropoffDate,
                      time: dropoffTime,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Text(
                "Pick-up & Drop-off",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Divider(color: Colors.grey.shade300, thickness: 1),
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: LocationRow(
                        label: "Pick-up",
                        location: pickupLocation,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: LocationRow(
                        label: "Drop-off",
                        location: dropoffLocation,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Car
              Text(
                "Car",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Economy",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 8),
              Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Toyota Yaris or similar",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Automatic • 5 seats • AC",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {},
                            child: const Text(
                              "View car",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 118,
                      width: 130,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        ImagesClass.yourtripcar,
                        width: 100,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                "Extras",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Divider(color: Colors.grey.shade300, thickness: 1),
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ExtraItem(
                      icon: Icons.shield_outlined,
                      title: "Rental car protection",
                      subtitle: "Covers damage to the rental car",
                      onAdd: () {},
                    ),
                    const Divider(),
                    ExtraItem(
                      icon: Icons.person_add_alt_1_outlined,
                      title: "Additional driver",
                      subtitle: "Allows an additional driver",
                      onAdd: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Confirm booking",
                    style: TextStyle(fontSize: 16, color: Colors.white),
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
