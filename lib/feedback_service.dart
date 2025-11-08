import 'model/feedback_item.dart';

class FeedbackService {
  static final FeedbackService _instance = FeedbackService._internal();

  factory FeedbackService() {
    return _instance;
  }

  FeedbackService._internal();

  final List<FeedbackItem> _feedbackList = [];

  List<FeedbackItem> getAllFeedback() {
    return _feedbackList;
  }

  void addFeedback(FeedbackItem item) {
    _feedbackList.add(item);
  }

  void removeFeedback(FeedbackItem item) {
    _feedbackList.remove(item);
  }
}
