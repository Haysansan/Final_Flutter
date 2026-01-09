import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final bool isKhmer;
  final List<Comment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    required this.isKhmer,
    required this.comments,
  });

  // int? get averageRate => null;
  double get averageRate {
    if (comments.isEmpty) return 0;
    final total = comments.fold(0, (sum, c) => sum + c.rate);
    return total / comments.length;
  }
}

class Comment {
  final String feedback;
  final int rate;
  Comment(
    ({String feedback, int rate}) param0, {
    required this.feedback,
    required this.rate,
  });
}
