import 'package:flutter/material.dart';
import '../services/apartment_service.dart';
import '../widgets/apartment_card.dart';
import '../widgets/city_chip.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> favoriteApartmentNames = [];

  @override
  Widget build(BuildContext context) {
    final apartments = ApartmentService.getAll();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: Colors.grey),
                  const SizedBox(width: 5),
                  const Text(
                    "Nouakchott",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: const Icon(Icons.notifications_none, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                "Trouver et Réserver",
                style: TextStyle(color: Colors.grey, fontSize: 18),
              ),
              const SizedBox(height: 8),
              const Text(
                "Les Meilleurs Appartements",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              SizedBox(
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CityChip(city: "Nouakchott"),
                    CityChip(city: "Nouadhibou"),
                    CityChip(city: "Atar"),
                    CityChip(city: "Rosso"),
                    CityChip(city: "Kaédi"),
                    CityChip(city: "Kiffa"),
                    CityChip(city: "Zouerate"),
                    CityChip(city: "Boghé"),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Populaire",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 300,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: apartments.length,
                  itemBuilder: (context, index) {
                    final apartment = apartments[index];
                    final isFav = favoriteApartmentNames.contains(apartment.name);

                    return ApartmentCard(
                      apartment: apartment,
                      compact: true,
                      isFavorite: isFav,
                      onFavoriteToggle: () {
                        setState(() {
                          isFav
                              ? favoriteApartmentNames.remove(apartment.name)
                              : favoriteApartmentNames.add(apartment.name);
                        });
                      },
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailPage(apartment: apartment),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: const [
                  Text(
                    "Recommandé",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Text(
                    "Voir tout",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ListView.builder(
                itemCount: apartments.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final apartment = apartments[index];
                  final isFav = favoriteApartmentNames.contains(apartment.name);

                  return ApartmentCard(
                    apartment: apartment,
                    compact: false,
                    isFavorite: isFav,
                    onFavoriteToggle: () {
                      setState(() {
                        isFav
                            ? favoriteApartmentNames.remove(apartment.name)
                            : favoriteApartmentNames.add(apartment.name);
                      });
                    },
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(apartment: apartment),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}