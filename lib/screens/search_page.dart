import 'package:flutter/material.dart';
import '../models/apartment_model.dart';
import '../services/apartment_service.dart';
import '../widgets/apartment_card.dart';
import 'detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  int selectedCategoryIndex = 0;
  String searchQuery = "";
  final List<String> favoriteApartmentNames = [];

  final List<String> categories = ["All", "Studio", "Double", "Family", "Luxe"];

  List<Apartment> get filteredApartments {
    List<Apartment> result = ApartmentService.getAll();

    if (categories[selectedCategoryIndex] != "All") {
      result = ApartmentService.filterByType(categories[selectedCategoryIndex]);
    }

    if (searchQuery.isNotEmpty) {
      result = result.where((apt) {
        return apt.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
            apt.city.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final displayList = filteredApartments;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Explore",
              style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 55,
                    padding: const EdgeInsets.symmetric(horizontal: 15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                        ),
                      ],
                    ),

                    child: TextField(
                      onChanged: (value) =>
                          setState(() => searchQuery = value),

                      decoration: const InputDecoration(
                        hintText: "Search",
                        icon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Container(
                  width: 55,
                  height: 55,

                  decoration: BoxDecoration(
                    color: const Color(0xFFE0B56A),
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Icon(Icons.tune, color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 45,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,

                itemBuilder: (context, index) {

                  final isSelected =
                      selectedCategoryIndex == index;

                  return GestureDetector(
                    onTap: () =>
                        setState(() => selectedCategoryIndex = index),

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),

                      margin: const EdgeInsets.only(right: 10),

                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE0B56A)
                            : Colors.white,

                        borderRadius: BorderRadius.circular(15),

                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? const Color(0xFFE0B56A)
                                    .withOpacity(0.3)
                                : Colors.black12,

                            blurRadius: 6,
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          categories[index],

                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Colors.black87,

                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: displayList.length,

                itemBuilder: (context, index) {

                  final apartment = displayList[index];

                  final isFav =
                      favoriteApartmentNames.contains(apartment.name);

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
                          builder: (_) =>
                              DetailPage(apartment: apartment),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}