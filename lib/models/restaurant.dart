import 'restaurant_type.dart';
import 'restaurant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment>? restaurantComment;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    this.restaurantComment,
  });
}
