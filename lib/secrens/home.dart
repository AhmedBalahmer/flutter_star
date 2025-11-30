import 'package:flutter/material.dart';
import 'package:flutter_star/secrens/place_details_screen.dart';
import 'package:provider/provider.dart';

import '../providers/place_provider.dart';
import '../models/place_model.dart';

import 'catogres/restaurant.dart';
import 'catogres/cofee.dart';
import 'catogres/net_cofee.dart';
import 'catogres/stores_screen.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController searchController = TextEditingController();
  final PageController _pageController = PageController(viewportFraction: 0.88);
  int _currentTopIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<PlaceProvider>(context, listen: false).fetchPlaces();
    });

    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentTopIndex) {
        setState(() => _currentTopIndex = page);
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final placeProvider = Provider.of<PlaceProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 250,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F155E),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                     const SizedBox(height: 35),
                    _searchBar(),
                    const SizedBox(height: 40),
                    _categories(),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'الأكثر تقييماً',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              _topRatedContent(placeProvider),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.orangeAccent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: searchController,
        textAlign: TextAlign.right,
        style: const TextStyle(color: Colors.white),
        onChanged: (value) {
          Provider.of<PlaceProvider>(
            context,
            listen: false,
          ).fetchPlaces(search: value);
        },
        decoration: const InputDecoration(
          hintText: 'ابحث...',
          hintStyle: TextStyle(color: Colors.white),
          prefixIcon: Icon(Icons.search, color: Colors.white),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20),
        ),
      ),
    );
  }

  Widget _categories() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildCategoryIcon(
          icon: Icons.store,
          label: 'المحلات التجارية',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const StoresScreen(category: 'store'),
              ),
            );
          },
        ),
        _buildCategoryIcon(
          icon: Icons.restaurant,
          label: 'المطاعم',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const RestaurantPage(category: 'restaurant')),
            );
          },
        ),
        _buildCategoryIcon(
          icon: Icons.local_cafe,
          label: 'الكافيهات',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CofeePage(category: 'cafe')),
            );
          },
        ),
        _buildCategoryIcon(
          icon: Icons.wifi,
          label: 'مقاهي الانترنت',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const NetCofee(category: 'net_cafe')),
            );
          },
        ),
      ],
    );
  }

  Widget _buildCategoryIcon({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.orangeAccent,
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _topRatedContent(PlaceProvider placeProvider) {
    if (placeProvider.loading) {
      return const SizedBox(
        height: 180,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (placeProvider.places.isEmpty) {
      return const SizedBox(
        height: 180,
        child: Center(child: Text("لا يوجد أماكن حالياً")),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _pageController,
            itemCount: placeProvider.places.length,
            itemBuilder: (context, index) {
              final place = placeProvider.places[index];
              return _buildTopRatedCard(place);
            },
          ),
        ),
        //8
        const SizedBox(height: 30),
        _dotsIndicator(placeProvider.places.length),
      ],
    );
  }

  Widget _buildTopRatedCard(PlaceModel place) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlaceDetailsScreen(place: place),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          image: place.imageUrl != null && place.imageUrl!.isNotEmpty
              ? DecorationImage(
                  image: NetworkImage(place.imageUrl!),
                  fit: BoxFit.cover,
                )
              : const DecorationImage(
                  image: AssetImage('assets/one.png'),
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }

  Widget _dotsIndicator(int length) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        length,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: _currentTopIndex == i ? 10 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: _currentTopIndex == i
                ? const Color(0xFF1F155E)
                : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}