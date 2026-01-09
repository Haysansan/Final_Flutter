// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantCommentsView(this.restaurant, {super.key});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.restaurant.name)),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            builder: (_) => RestaurantCommentsForm(widget.restaurant),
          );

          setState(() {});
        },
      ),

      body: Column(
        children: [
          Row(
            children: [
              RestaurantTypeChip(widget.restaurant.type),
              StarsChip(widget.restaurant.averageRate),
            ],
          ),

          Expanded(
            child: ListView(
              children: widget.restaurant.comments
                  .map(
                    (c) => ListTile(
                      title: Text(c.feedback),
                      trailing: Text("${c.rate} ★"),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
