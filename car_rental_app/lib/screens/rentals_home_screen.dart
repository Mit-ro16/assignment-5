import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import '../assets/images_class.dart';
import 'package:car_rental_app/popular_locations_card.dart';
import 'package:car_rental_app/rental_categories_card.dart';

import 'trip_screen.dart';

class RentalsHomeScreen extends StatelessWidget {
  const RentalsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Rentals',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            padding: const EdgeInsets.only(right: 20),
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
          child: Column(
            children: [
              // Search and most UI kept same...
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: const Color.fromRGBO(242, 242, 242, 1),
                  hintText: 'Where to?',
                  hintStyle: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color.fromRGBO(97, 138, 97, 1),
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color.fromRGBO(97, 138, 97, 1),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  "  Popular Locations",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    PopularLocationsCard(
                      locationName: "NewYork",
                      imagePath: ImagesClass.newyork,
                      from: "From 50/day",
                    ),
                    const SizedBox(width: 15),
                    PopularLocationsCard(
                      locationName: "Miami",
                      imagePath: ImagesClass.miami,
                      from: "From 45/day",
                    ),
                    const SizedBox(width: 15),
                    PopularLocationsCard(
                      locationName: "London",
                      imagePath: ImagesClass.newyork,
                      from: "From 50/day",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  " Rental Categories",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  RentalCategoriesCard(
                    carType: "Luxary",
                    imagePath: ImagesClass.luxury,
                    descrption: "Arrive in style",
                  ),
                  const SizedBox(width: 10),
                  RentalCategoriesCard(
                    carType: "SUV",
                    imagePath: ImagesClass.suv,
                    descrption: "Adventures wait",
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  RentalCategoriesCard(
                    carType: "Electric",
                    imagePath: ImagesClass.electric,
                    descrption: "Ecofriendly Rides",
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  " Last Minute Deals",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        "Weekend getaway",
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Save 20% on rentals of 3+ days",
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: const Color.fromRGBO(97, 138, 97, 1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 25),
                  Image.asset(ImagesClass.lastminute),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  " Customer Reviews",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromRGBO(18, 23, 18, 1),
        unselectedItemColor: const Color.fromRGBO(97, 138, 97, 1),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        items: [
          BottomNavigationBarItem(
            icon: IconButton(onPressed: () {}, icon: const Icon(Icons.home)),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const TripsScreen()));
              },
              icon: const Icon(Icons.directions_car),
            ),
            label: "Trips",
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
