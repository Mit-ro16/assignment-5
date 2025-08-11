// lib/screens/trip_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'your_trip_details_screen.dart';
import 'package:car_rental_app/bloc/trip_details/trip_details_bloc.dart';
import 'package:car_rental_app/bloc/trip_details/trip_details_event.dart';
import 'package:car_rental_app/bloc/trip_details/trip_details_state.dart';

class TripDetailScreen extends StatefulWidget {
  const TripDetailScreen({super.key});
  @override
  State createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  final pickupController = TextEditingController();
  final dropoffController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();

  @override
  void dispose() {
    pickupController.dispose();
    dropoffController.dispose();
    startController.dispose();
    endController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TripDetailsBloc, TripDetailsState>(
      listener: (context, state) {
        if (state.confirmed) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => YourTripDetailsScreen(
                pickupLocation: state.pickupLocation,
                dropoffLocation: state.dropoffLocation,
                pickupDate: state.pickupDateTime,
                pickupTime: state.pickupDateTime,
                dropoffDate: state.dropoffDateTime,
                dropoffTime: state.dropoffDateTime,
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            actions: const [
              Padding(
                padding: EdgeInsets.all(20),
                child: Icon(Icons.help_outline),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Trip Details",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Pickup Location",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: pickupController..text = state.pickupLocation,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color.fromRGBO(242, 242, 242, 1),
                      suffixIcon: const Icon(
                        Icons.location_on_outlined,
                        color: Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ),
                    onChanged: (v) => context.read<TripDetailsBloc>().add(
                      PickupLocationChanged(v),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Dropoff Location",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: dropoffController..text = state.dropoffLocation,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color.fromRGBO(242, 242, 242, 1),
                      suffixIcon: const Icon(
                        Icons.location_on_outlined,
                        color: Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ),
                    onChanged: (v) => context.read<TripDetailsBloc>().add(
                      DropoffLocationChanged(v),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Rental Start",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: startController..text = state.pickupDateTime,
                    readOnly: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color.fromRGBO(242, 242, 242, 1),
                      suffixIcon: const Icon(
                        Icons.calendar_today_outlined,
                        color: Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ),
                    onTap: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (pickedDate == null) return;
                      final pickedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (pickedTime == null) return;
                      final text =
                          '${pickedDate.day}/${pickedDate.month}/${pickedDate.year} ${pickedTime.format(context)}';
                      context.read<TripDetailsBloc>().add(
                        RentalStartSelected(text),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Rental End",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: endController..text = state.dropoffDateTime,
                    readOnly: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color.fromRGBO(242, 242, 242, 1),
                      suffixIcon: const Icon(
                        Icons.calendar_today_outlined,
                        color: Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ),
                    onTap: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );
                      if (pickedDate == null) return;
                      final pickedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (pickedTime == null) return;
                      final text =
                          '${pickedDate.day}/${pickedDate.month}/${pickedDate.year} ${pickedTime.format(context)}';
                      context.read<TripDetailsBloc>().add(
                        RentalEndSelected(text),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Optional Add-ons",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Insurance",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "15/Day",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(97, 138, 97, 1),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Switch(
                        value: state.insurance,
                        onChanged: (v) => context.read<TripDetailsBloc>().add(
                          ToggleInsurance(v),
                        ),
                        activeColor: const Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "GPS",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "10/Day",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color.fromRGBO(97, 138, 97, 1),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Switch(
                        value: state.gps,
                        onChanged: (v) =>
                            context.read<TripDetailsBloc>().add(ToggleGPS(v)),
                        activeColor: const Color.fromRGBO(97, 138, 97, 1),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Price Summary",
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
                        context.read<TripDetailsBloc>().add(ConfirmTripEvent());
                      },
                      child: Text(
                        "Confirm Trip",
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
      },
    );
  }
}
