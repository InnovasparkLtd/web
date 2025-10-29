import 'blog_model.dart';

class BlogService {
  static final BlogService _instance = BlogService._internal();
  factory BlogService() => _instance;
  BlogService._internal();

  List<Blog> _blogs = [
    Blog(
      id: '1',
      title: 'The five devices you need to work anytime, anywhere',
      category: 'Tech IT',
      date: 'January 9, 2025',
      author: 'By Admin',
      excerpt: 'Discover the essential devices for remote work productivity in any environment. Learn how to create the perfect mobile office setup that boosts your efficiency and keeps you connected no matter where you are.',
      image: 'assets/images/blog1.jpg', // Add actual image path
      content: 'Full article content about remote work devices...',
      isFeatured: true,
      imageWidth: 400,
    ),
    Blog(
      id: '2',
      title: 'Mobile app design trends for 2025',
      category: 'Design',
      date: 'March 15, 2025',
      author: 'By Design Team',
      excerpt: 'Explore the latest trends shaping mobile application design this year and how they impact user experience.',
      image: 'assets/images/blog2.jpg', // Add actual image path
      content: 'Full article content about mobile design trends...',
    ),
    Blog(
      id: '3',
      title: 'Protecting your digital assets from cyber threats',
      category: 'Security',
      date: 'June 22, 2025',
      author: 'By Security Team',
      excerpt: 'Essential cybersecurity practices every business should implement to protect their digital assets and customer data.',
      image: 'assets/images/blog3.jpg', // Add actual image path
      content: 'Full article content about cybersecurity...',
    ),
    Blog(
      id: '4',
      title: 'How to choose the right e-commerce platform',
      category: 'Development',
      date: 'April 5, 2025',
      author: 'By Dev Team',
      excerpt: 'A comprehensive guide to selecting the perfect e-commerce platform for your business needs and growth goals.',
      image: 'assets/images/case1.jpg', // Add actual image path
      content: 'Full article content about e-commerce platforms...',
    ),
    Blog(
      id: '5',
      title: 'The future of cloud computing in business',
      category: 'Cloud',
      date: 'May 18, 2025',
      author: 'By Cloud Team',
      excerpt: 'How cloud computing is transforming business operations and what to expect in the coming years.',
      image: 'assets/images/case2.jpg', // Add actual image path
      content: 'Full article content about cloud computing...',
    ),
    Blog(
      id: '6',
      title: 'Digital marketing strategies for 2025',
      category: 'Marketing',
      date: 'February 12, 2025',
      author: 'By Marketing Team',
      excerpt: 'Effective digital marketing strategies that will help your business grow in the competitive online landscape.',
      image: 'assets/images/case3.jpg', // Add actual image path
      content: 'Full article content about digital marketing...',
    ),

  ];
  // Get all blogs
  List<Blog> getAllBlogs() {
    return _blogs;
  }

  // Get featured blogs
  List<Blog> getFeaturedBlogs() {
    return _blogs.where((blog) => blog.isFeatured).toList();
  }

  // Get latest blogs (for main page)
  List<Blog> getLatestBlogs({int count = 3}) {
    return _blogs.take(count).toList();
  }

  // Get blogs by category
  List<Blog> getBlogsByCategory(String category) {
    return _blogs.where((blog) => blog.category == category).toList();
  }

  // Add new blog
  void addBlog(Blog newBlog) {
    _blogs.insert(0, newBlog); // Add to beginning to show latest first
  }


  // Get blog by ID
  Blog? getBlogById(String id) {
    try {
      return _blogs.firstWhere((blog) => blog.id == id);
    } catch (e) {
      return null;
    }
  }
}