import 'package:flutter/material.dart';
import '../models/apartment_model.dart';

class ApartmentCard extends StatelessWidget {
  final Apartment apartment;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;
  final bool compact;

  const ApartmentCard({
    super.key,
    required this.apartment,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {

    if (compact) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 260,
          margin: const EdgeInsets.only(right: 20),
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),

            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.network(
                  apartment.image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                apartment.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                apartment.type,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              Row(
                children: [

                  Text(
                    apartment.price,
                    style: const TextStyle(
                      color: Color(0xFFE0B56A),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: onFavoriteToggle,

                    child: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,

                      color: isFavorite
                          ? Colors.red
                          : const Color(0xFFE0B56A),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
            ),
          ],
        ),

        child: Row(
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.network(
                apartment.image,
                width: 100,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    apartment.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    apartment.type,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Text("${apartment.rating}"),
                    ],
                  ),
                ],
              ),
            ),

            Text(
              apartment.price,
              style: const TextStyle(
                color: Color(0xFFE0B56A),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}