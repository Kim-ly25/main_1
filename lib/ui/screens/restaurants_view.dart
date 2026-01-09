import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';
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
  bool isCheck = false;
  final Map<int, List<RestaurantComment>> _addcomment = {};
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: isCheck, 
                  onChanged: (bool? value){
                    setState(() {
                      isCheck = value!;
                    });
                  }
                ),
                Text(
                  "Show only Khmer restaurants",
                  style: TextStyle(
                    decoration: TextDecoration.none,
                  ),
                )
              ],
            ),
            SizedBox(height: 14,),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = widget.restaurants[index];

                  // filter by Khmer type when checkbox is checked
                  if (isCheck && restaurant.type != RestaurantType.khmer) {
                    return SizedBox.shrink();
                  }

                  double avgStars(Restaurant r, int idx) {
                    final original = r.restaurantComment ?? [];
                    final extras = _addcomment[idx] ?? [];
                    final all = [...original, ...extras];
                    if (all.isEmpty) return 0.0;
                    final total = all.map((c) => c.star).reduce((i, j) => i + j);
                    return total / all.length;
                  }

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RestaurantCommentsView(
                            restaurant: restaurant,
                            initialComments: [...?restaurant.restaurantComment, ...?_addcomment[index]],
                            onCommentAdded: (comment) {
                              setState(() {
                                _addcomment[index] = [...?_addcomment[index], comment];
                              });
                            },
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            restaurant.name,
                            style: TextStyle(
                              fontSize: 20,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              StarsChip(number: avgStars(restaurant, index)),
                              SizedBox(width: 8),
                              RestaurantTypeChip(type: restaurant.type.name, color: restaurant.type.color),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      )
    );
  }
}
 