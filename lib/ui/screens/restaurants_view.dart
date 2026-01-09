import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
// import '../../models/restaurant_type.dart';
import '../widgets/chip/checkbox.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;
  @override
  Widget build(BuildContext context) {
    final List<Restaurant> filteredRestaurants = onlyKhmer
        ? widget.restaurants.where((r) => r.isKhmer).toList()
        : widget.restaurants;
    // Widget content = const Center(child: Text('No items added yet.'));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          SimpleCheckbox(
            value: onlyKhmer,
            onChanged: (v) => setState(() => onlyKhmer = v),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = filteredRestaurants[index];
                return ListTile(
                  title: Text(restaurant.name),
                  subtitle: Row(
                    children: [
                      RestaurantTypeChip(restaurant.type),
                      const SizedBox(width: 8),
                      StarsChip(restaurant.averageRate),
                    ],
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RestaurantCommentsView(restaurant),
                      ),
                    );
                    setState(() {});
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// class RestaurantTile extends StatelessWidget {
//   const RestaurantTile({super.key, required this.restaurant});

//   final Restaurant restaurant;

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: Text(restaurant.name),
//       // address: Text(restaurant.name),
//       // type: Text(restaurant.type),
//     );
//   }
// }
