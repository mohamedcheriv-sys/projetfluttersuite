import 'package:flutter/material.dart';

class CityChip extends StatelessWidget {
  final String city;

  const CityChip({
    super.key,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(
          city,
          style: const TextStyle(
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}