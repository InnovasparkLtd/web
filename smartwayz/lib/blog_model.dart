class Blog {
  final String id;
  final String title;
  final String category;
  final String date;
  final String author;
  final String excerpt;
  final String image;
  final String content;
  final bool isFeatured;
  final double? imageWidth;

  Blog({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.author,
    required this.excerpt,
    required this.image,
    required this.content,
    this.isFeatured = false,
    this.imageWidth
  });
}