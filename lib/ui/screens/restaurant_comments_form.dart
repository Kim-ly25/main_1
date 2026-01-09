// YOUR CODE
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Function(int stars, String feedback) onCommentAdded;
  
  const RestaurantCommentsForm({
    super.key,
    required this.onCommentAdded,
  });
  
  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int _selectedStars = 0;
  final TextEditingController _feedbackController = TextEditingController();
  bool _hasError = false;
  
  void _submitComment() {
    if (_feedbackController.text.isEmpty) {
      setState(() {
        _hasError = true;
      });
      return;
    }
    
    widget.onCommentAdded(_selectedStars, _feedbackController.text);
    Navigator.pop(context);
  }
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'How was your dinner?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            // Stars selection
            const Text(
              'Select your rating:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              value: _selectedStars,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: List.generate(4, (index) {
                return DropdownMenuItem<int>(
                  value: index,
                  child: Text('$index stars'),
                );
              }),
              onChanged: (value) {
                setState(() {
                  _selectedStars = value ?? 0;
                });
              },
            ),
            const SizedBox(height: 24),
            
            // Feedback input
            const Text(
              'Any feedback?',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _feedbackController,
              maxLength: 50,
              maxLines: 3,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                errorText: _hasError ? 'Enter your feedback' : null,
                counterText: '${_feedbackController.text.length}/50',
              ),
              onChanged: (value) {
                setState(() {
                  _hasError = false;
                });
              },
            ),
            const SizedBox(height: 32),
            
            // Submit button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitComment,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'COMMENT',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}