import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/place_provider.dart';
import '../../models/place_model.dart';
import '../place_details_screen.dart';

class CofeePage extends StatefulWidget {
  final String category;

  const CofeePage({super.key, required this.category});

  @override
  State<CofeePage> createState() => _CofeePageState();
}

class _CofeePageState extends State<CofeePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<PlaceProvider>(context, listen: false)
          .fetchPlaces(category: widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    final placeProvider = Provider.of<PlaceProvider>(context);

    return Scaffold(
      appBar:AppBar(
        backgroundColor: const Color(0xFF1F155E),
        elevation: 0,
        centerTitle: true,
        title: Text(
          _getArabicTitle(widget.category),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
         ),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: placeProvider.loading
          ? const Center(child: CircularProgressIndicator())
          : placeProvider.places.isEmpty
              ? const Center(child: Text("لا توجد بيانات"))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: placeProvider.places.length,
                  itemBuilder: (context, index) {
                    final PlaceModel place = placeProvider.places[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PlaceDetailsScreen(place: place),
                            ),
                          );
                        },
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundImage: place.imageUrl != null &&
                                  place.imageUrl!.isNotEmpty
                              ? NetworkImage(place.imageUrl!)
                              : null,
                          backgroundColor: Colors.orangeAccent,
                          child: place.imageUrl == null
                              ? const Icon(Icons.coffee, color: Colors.white)
                              : null,
                        ),
                        title: Text(
                          place.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Row(
                          children: [
                            const Icon(Icons.star,
                                size: 18, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(place.avgRating.toStringAsFixed(1)),
                            const SizedBox(width: 8),
                            Text("(${place.ratingCount})"),
                          ],
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PlaceDetailsScreen(place: place),
                              ),
                            );
                          },
                          child: const Text("التفاصيل"),
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  String _getArabicTitle(String category) {
    switch (category) {
      case "store":
        return "المحلات التجارية";
      case "restaurant":
        return "المطاعم";
      case "cafe":
        return "الكافيهات";
      case "net_cafe":
        return "مقاهي الانترنت";
      default:
        return "الأماكن";
    }
  }
}