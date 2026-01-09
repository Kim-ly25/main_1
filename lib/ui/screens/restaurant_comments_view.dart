import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({
    super.key,
    required this.restaurant,
    this.initialComments,
    this.onCommentAdded,
  });

  final Restaurant restaurant;
  final List<RestaurantComment>? initialComments;
  final void Function(RestaurantComment)? onCommentAdded;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  late List<RestaurantComment> _comments;

  @override
  void initState() {
    super.initState();
    if (widget.initialComments != null) {
      _comments = List<RestaurantComment>.from(widget.initialComments!);
    } else {
      _comments = widget.restaurant.restaurantComment != null
          ? List<RestaurantComment>.from(widget.restaurant.restaurantComment!)
          : <RestaurantComment>[];
    }
  }

  Future<void> _openCommentForm() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => RestaurantCommentsForm(
        onCommentAdded: (stars, feedback) {
          final comment = RestaurantComment(
            feedback: feedback,
            star: stars,
          );
          setState(() {
            _comments.add(comment);
          });
          if (widget.onCommentAdded != null) widget.onCommentAdded!(comment);
        },
      ),
    );
  }

  double _avgStars() {
    if (_comments.isEmpty) return 0.0;
    final total = _comments
        .map((comment) => comment.star)
        .reduce((i, j) => i + j);
    return total / _comments.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            height: 130,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.restaurant.name, style: TextStyle(fontSize: 25)),
                Text(widget.restaurant.address),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RestaurantTypeChip(
                      type: widget.restaurant.type.name,
                      color: widget.restaurant.type.color,
                    ),
                    SizedBox(width: 8),
                    StarsChip(number: _avgStars()),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _comments.isEmpty
                ? Center(child: Text('No comments yet'))
                : ListView.builder(
                    padding: EdgeInsets.all(12),
                    itemCount: _comments.length,
                    itemBuilder: (context, index) {
                      final c = _comments[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text(c.feedback)),
                            SizedBox(width: 12),
                            Text(c.star.toString()),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: CircleBorder(),
        onPressed: _openCommentForm,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}
