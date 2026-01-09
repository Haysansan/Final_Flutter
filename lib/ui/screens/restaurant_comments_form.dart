import 'package:flutter/material.dart';
// import '../screens/restaurant_comments_view.dart';
import '../../models/restaurant.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantCommentsForm(this.restaurant, {super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int rate = 0;
  String feedback = '';
  bool error = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButton<int>(
            value: rate,
            items: List.generate(
              6,
              (i) => DropdownMenuItem(value: i, child: Text("$i ★")),
            ),
            onChanged: (v) => setState(() => rate = v!),
          ),
          TextField(
            decoration: const InputDecoration(labelText: "Feedback"),
            onChanged: (v) => feedback = v,
          ),

          if (error)
            const Text(
              "Feedback is required",
              style: TextStyle(color: Colors.red),
            ),
          ElevatedButton(
            child: const Text("COMMENT"),
            onPressed: () {
              if (feedback.isEmpty) {
                setState(() => error = true);
                return;
              }
              //   widget.restaurant.comments.add(
              //     Comment(feedback: feedback, rate: rate),
              //   );
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
