class ReviewItem {
  final String backgroundImage;
  final String date;
  final double rating;
  final String reviewerImageUrl;
  final String title;
  final String location;
  final String reviewText;

  ReviewItem({
    required this.backgroundImage,
    required this.date,
    required this.rating,
    required this.reviewerImageUrl,
    required this.title,
    required this.location,
    required this.reviewText,
  });
}