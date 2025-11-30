
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/place_model.dart';
import '../providers/review_provider.dart';
import '../secrens/revwis.dart';

class PlaceDetailsScreen extends StatefulWidget {
  final PlaceModel place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ReviewProvider>(
        context,
        listen: false,
      ).fetchReviews(widget.place.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reviewProvider = Provider.of<ReviewProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _headerImage(context),
            _placeDetails(),
            const SizedBox(height: 16),
            _reviewsSection(reviewProvider),
            const SizedBox(height: 20),
            _rateButton(context),
          ],
        ),
      ),
    );
  }

  Widget _headerImage(context) {
    return Stack(
      children: [
        // Container(
        //   height: 230,
        //   width: double.infinity,
        //   decoration: BoxDecoration(
        //     image: DecorationImage(
        //       image: (widget.place.imageUrl != null &&
        //               widget.place.imageUrl!.isNotEmpty)
        //           ? NetworkImage(widget.place.imageUrl!)
        //           : const AssetImage("assets/one.png") as ImageProvider,
        //       fit: BoxFit.cover,
        //     ),
        //   ),
        // ),
        Container(
          height: 230,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image:
                  (widget.place.imageUrl != null &&
                      widget.place.imageUrl!.isNotEmpty)
                  ? NetworkImage(
                      "http://YOUR-IP:8000/${widget.place.imageUrl!}",
                    )
                  : const AssetImage("assets/one.png") as ImageProvider,
              fit: BoxFit.cover,
            ),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: CircleAvatar(
              backgroundColor: Colors.black45,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _placeDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            widget.place.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                widget.place.avgRating.toStringAsFixed(1),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 20),
              Text(
                "${widget.place.ratingCount} تقييم",
                style: const TextStyle(color: Colors.grey),
              ),
              const Icon(Icons.comment, size: 18, color: Colors.grey),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            widget.place.description ?? "لا يوجد وصف",
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 15, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _reviewsSection(ReviewProvider provider) {
    if (provider.loading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.reviews.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text("لا توجد مراجعات بعد"),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.reviews.length,
      itemBuilder: (context, index) {
        final r = provider.reviews[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            title: Text(r.userName, textAlign: TextAlign.right),
            subtitle: Text(r.comment, textAlign: TextAlign.right),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(r.rating.toString()),
                const SizedBox(width: 5),
                const Icon(Icons.star, color: Colors.amber),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _rateButton(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddReviewScreen(placeId: widget.place.id),
              ),
            );
          },
          child: const Text(
            "قيّم الآن",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
