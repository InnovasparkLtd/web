import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'blog_model.dart';
import 'blog_service.dart';
import 'ServicesPage.dart';
import 'main.dart';
import 'ContactPage.dart';
import 'AboutUsPage.dart';
import 'PortfolioPage.dart';

class BlogsPage extends StatefulWidget {
  const BlogsPage({super.key});

  @override
  State<BlogsPage> createState() => _BlogsPageState();
}

class _BlogsPageState extends State<BlogsPage> {
  String selectedCategory = 'All';
  List<Blog> filteredBlogs = [];
  @override
  void initState() {
    super.initState();
    _filterBlogs();
  }
  void _filterBlogs() {
    final blogService = BlogService();
    final allBlogs = blogService.getAllBlogs();

    if (selectedCategory == 'All') {
      filteredBlogs = allBlogs;
    } else {
      filteredBlogs = allBlogs.where((blog) => blog.category == selectedCategory).toList();
    }
  }

  final List<Map<String, dynamic>> socialIcons = [
    {'icon': Icons.facebook, 'url': 'https://facebook.com'},
    {'icon': FontAwesomeIcons.linkedin, 'url': 'https://linkedin.com'},
    {'icon': Icons.camera_alt, 'url': 'https://www.instagram.com/innovasparkk/'},

  ];

  // Helper methods
  Future<void> _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  Widget _buildFooterLink(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: () {},
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.grey[400],
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey[400]),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlogCard(BuildContext context, Blog blog) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    double imageWidth = double.infinity; // Default width
    if (blog.id == '1') {
      imageWidth = 400; // Custom width for blog with id '1'
    }
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // Increased border radius
      ),
      margin: const EdgeInsets.only(bottom: 20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), // Consistent border radius
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with rounded corners
            Container(
              height: isMobile ? 180 : 220,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16), // Match card radius
                  topRight: Radius.circular(16), // Match card radius
                ),
                child: blog.image.isNotEmpty
                    ? Image.asset(
                  blog.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return _buildPlaceholderImage(isMobile ? 180 : 220);
                  },
                )
                    : _buildPlaceholderImage(isMobile ? 180 : 220),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20), // Increased padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category and date row
                  Wrap(
                    spacing: 8,
                    runSpacing: 8, // Added run spacing for overflow
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6), // Increased padding
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20), // Rounded badge
                        ),
                        child: Text(
                          blog.category,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        blog.date,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16), // Increased spacing
                  // Title
                  Text(
                    blog.title,
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 18 : 20, // Slightly larger
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12), // Increased spacing
                  // Excerpt
                  Text(
                    blog.excerpt,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16), // Increased spacing
                  // Author and read more
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16, // Slightly larger
                        backgroundColor: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 10), // Increased spacing
                      Expanded(
                        child: Text(
                          blog.author,
                          style: GoogleFonts.poppins(
                            fontSize: 13, // Slightly larger
                            color: Colors.grey[600],
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 10), // Added spacing
                      TextButton(
                        onPressed: () {
                          _showBlogDetail(context, blog);
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          minimumSize: const Size(60, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Read More →',
                          style: GoogleFonts.poppins(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w600, // Bolder
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  // Placeholder image widget
  Widget _buildPlaceholderImage(double height) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image, size: 40, color: Colors.grey[400]),
          const SizedBox(height: 8),
          Text(
            'No Image',
            style: GoogleFonts.poppins(
              color: Colors.grey[500],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // Blog detail dialog
  void _showBlogDetail(BuildContext context, Blog blog) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          blog.title,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 24),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ),
                // Image with rounded corners
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: blog.image.isNotEmpty
                        ? Image.asset(
                      blog.image,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          color: Colors.grey[200],
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.image, size: 50, color: Colors.grey[400]),
                              const SizedBox(height: 8),
                              Text(
                                'No Image Available',
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                        : Container(
                      height: 200,
                      color: Colors.grey[200],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image, size: 50, color: Colors.grey[400]),
                          const SizedBox(height: 8),
                          Text(
                            'No Image Available',
                            style: GoogleFonts.poppins(
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Content
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              blog.category,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            blog.date,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            blog.author,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        blog.content,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[700],
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                'Close',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Updated _buildCategoryChip function with working onSelected
  Widget _buildCategoryChip(BuildContext context, {
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onSelected,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: FilterChip(
        label: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
        avatar: Icon(
          icon,
          size: 16,
          color: isSelected ? Colors.white : Theme.of(context).primaryColor,
        ),
        selected: isSelected,
        onSelected: (bool value) {
          onSelected();
        },
        backgroundColor: Colors.white,
        selectedColor: Theme.of(context).primaryColor,
        shape: StadiumBorder(
          side: BorderSide(
            color: Theme.of(context).primaryColor,
            width: 1.5,
          ),
        ),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );
  }

  // Mobile menu drawer - UPDATED VERSION
  Widget _buildMobileMenuDrawer(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 350;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Top info bar in drawer
          Container(
            color: Colors.blue[700],
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.email, size: isSmallScreen ? 14 : 16, color: Colors.white),
                      SizedBox(width: isSmallScreen ? 6 : 8),
                      Expanded(
                        child: Text(
                          'info@innovaspark.co.uk',
                          style: GoogleFonts.poppins(
                            fontSize: isSmallScreen ? 10 : 12,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: socialIcons.map((social) {
                    return IconButton(
                      icon: Icon(social['icon'], size: isSmallScreen ? 14 : 16),
                      color: Colors.white,
                      onPressed: () => _launchURL(social['url']),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(maxWidth: 36, maxHeight: 36),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // Custom header with reduced space
          Container(
            padding: const EdgeInsets.only(left: 16, top: 20, bottom: 16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: Row(
              children: [
                Image.asset('assets/images/CompanyLogor.png',
                  height: 40,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 40,
                      width: 40,
                      color: Colors.grey[300],
                      child: const Icon(Icons.business),
                    );
                  },
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: Text(
              'Home',
              style: GoogleFonts.poppins(),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: Text(
              'About',
              style: GoogleFonts.poppins(),

            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUsPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.design_services),
            title: Text(
              'Services',
              style: GoogleFonts.poppins(),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ServicesPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.work),
            title: Text(
              'Portfolio',
              style: GoogleFonts.poppins(),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PortfolioPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: Text(
              'Blog',
              style: GoogleFonts.poppins(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BlogsPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_page),
            title: Text(
              'Contact',
              style: GoogleFonts.poppins(),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ContactPage()),
              );
            },
          ),
          // Bottom section with button - no extra space
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                'Get A Quote',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build responsive app bar
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return AppBar(
      title: Row(
        children: [
          Image.asset('assets/images/CompanyLogor.png', height: 55),
          const SizedBox(width: 10),
        ],
      ),
      centerTitle: false,
      backgroundColor: Colors.white,
      elevation: 2,
      automaticallyImplyLeading: isMobile, // Show back button only on mobile
      actions: isMobile ? null : [
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          },
          child: Text(
            'Home',
            style: GoogleFonts.poppins(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AboutUsPage()),
            );
          },
          child: Text(
            'About',
            style: GoogleFonts.poppins(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        TextButton(
          onPressed: () {  Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ServicesPage()),
          );},
          child: Text(
            'Services',
            style: GoogleFonts.poppins(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const PortfolioPage()),
            );
          },
          child: Text(
            'Portfolio',
            style: GoogleFonts.poppins(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BlogsPage()),
            );
          },
          child: Text(
            'Blog',
            style: GoogleFonts.poppins(
              color: Theme.of(context).primaryColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ContactPage()),
            );
          },
          child: Text(
            'Contact',
            style: GoogleFonts.poppins(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ContactPage()),
            );
          },
          child: Text(
            'Get A Quote',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  // Build responsive footer
  Widget _buildFooter(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 32),
      color: const Color(0xFF2A3A4A),
      child: isMobile
          ? _buildMobileFooter(context)
          : _buildDesktopFooter(context),
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo and description
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset('assets/images/CompanyLogor.png', height: 35),
                const SizedBox(width: 10),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Innovative IT solutions for your business growth and digital transformation.',
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  'Follow Us ',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.facebook, size: 20),
                  color: Colors.white,
                  onPressed: () => _launchURL('https://facebook.com'),
                ),
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.linkedin, size: 18),
                  color: Colors.white,
                  onPressed: () => _launchURL('https://linkedin.com'),
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt, size: 20),
                  color: Colors.white,
                  onPressed: () => _launchURL('https://www.instagram.com/innovasparkk/'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Quick Links
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Links',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                InkWell(
                  onTap: () => Navigator.pushNamed(context, '/'),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Home',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigate to About Us page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutUsPage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'About Us',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigate to About Us page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ServicesPage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Services',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigate to About Us page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PortfolioPage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Portfolio',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigate to About Us page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BlogsPage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Blog',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigate to About Us page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ContactPage(),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Contact',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        // Contact Info
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Us',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildContactInfo(Icons.email, 'info@innovaspark.co.uk'),
            _buildContactInfo(Icons.phone, '+44 7427 317090'),
            _buildContactInfo(Icons.location_on, '124 City Road London Uk'),
          ],
        ),
        const SizedBox(height: 24),
        // Newsletter
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Newsletter',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Subscribe to our newsletter for the latest updates.',
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                hintText: 'Your email address',
                hintStyle: TextStyle(color: Colors.grey[500], fontSize: 13),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send, size: 18, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ),
          ],
        ),
        const Divider(color: Colors.grey, height: 32),
        // Copyright
        Column(
          children: [
            Text(
              '© ${DateTime.now().year} Innovaspark. All Rights Reserved',
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Privacy Policy',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Terms & Conditions',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo and description - Reduced flex to prevent overflow
            Expanded(
              flex: 2, // Reduced from default 4 to give more space to other sections
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/CompanyLogor.png',
                        height: 40,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 40,
                            width: 40,
                            color: Colors.grey[300],
                            child: const Icon(Icons.business),
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 250, // Fixed width to prevent text from expanding too much
                    child: Text(
                      'Innovative IT solutions for your business growth and digital transformation.',
                      style: GoogleFonts.poppins(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Follow Us',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.facebook, size: 20),
                            color: Colors.white,
                            onPressed: () => _launchURL('https://facebook.com'),

                            constraints: const BoxConstraints(maxWidth: 32, maxHeight: 32),
                          ),
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.linkedin, size: 18),
                            color: Colors.white,
                            onPressed: () => _launchURL('https://linkedin.com'),

                            constraints: const BoxConstraints(maxWidth: 32, maxHeight: 32),
                          ),
                          IconButton(
                            icon: const Icon(Icons.camera_alt, size: 20),
                            color: Colors.white,
                            onPressed: () => _launchURL('https://www.instagram.com/innovasparkk/'),

                            constraints: const BoxConstraints(maxWidth: 32, maxHeight: 32),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),

            // Quick Links
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Links',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () => Navigator.pushNamed(context, '/'),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Home',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // Navigate to About Us page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AboutUsPage(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'About Us',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // Navigate to About Us page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ServicesPage(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Services',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // Navigate to About Us page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PortfolioPage(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Portfolio',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // Navigate to About Us page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BlogsPage(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Blog',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // Navigate to About Us page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ContactPage(),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'Contact',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),

            // Contact Info
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact Us',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildContactInfo(Icons.email, 'info@innovaspark.co.uk'),
                  _buildContactInfo(Icons.phone, '+44 7427 317090'),
                  _buildContactInfo(Icons.location_on, '124 City Road London Uk'),
                ],
              ),
            ),
            const SizedBox(width: 20),

            // Newsletter
            Expanded(
              flex: 2, // Give newsletter more space
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Newsletter',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Subscribe to our newsletter for the latest updates.',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Your email address',
                        hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.send, color: Colors.white, size: 18),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Divider(color: Colors.grey, height: 1),
        const SizedBox(height: 16),

        // Copyright - Updated to use Wrap for better responsiveness
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '© ${DateTime.now().year} InnovaSpark. All Rights Reserved',
              style: GoogleFonts.poppins(
                color: Colors.grey[400],
                fontSize: 12,
              ),
            ),
            SizedBox(width: 40,),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Privacy Policy',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Terms & Conditions',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Top info bar widget
  Widget _buildTopInfoBar(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: Colors.blue[700],
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (!isMobile)
            screenWidth > 800
                ? Row(
              children: [
                const Icon(Icons.email, size: 16, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  'info@innovaspark.co.uk',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 20),
                const Icon(Icons.phone, size: 16, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  '+44 7427 317090',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            )
                : Row(
              children: [
                const Icon(Icons.email, size: 16, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  'info@innovaspark.co.uk',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            )
          else
            Expanded(
              child: Row(
                children: [
                  const Icon(Icons.email, size: 14, color: Colors.white),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'info@innovaspark.co.uk',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: socialIcons.map((social) {
              return IconButton(
                icon: Icon(social['icon'], size: isMobile ? 14 : 16),
                color: Colors.white,
                onPressed: () => _launchURL(social['url']),
                padding: isMobile ? const EdgeInsets.all(4) : null,
                constraints: isMobile ? const BoxConstraints(maxWidth: 32, maxHeight: 32) : null,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 900;

    // Get blogs from service
    final blogService = BlogService();
    final allBlogs = blogService.getAllBlogs();
    final featuredBlogs = blogService.getFeaturedBlogs();

    return Scaffold(
      drawer: isMobile ? _buildMobileMenuDrawer(context) : null,
      body: SingleChildScrollView(

        child: Column(
          children: [
            _buildTopInfoBar(context),
            _buildAppBar(context),
            // Blogs Hero Section
            Container(
              padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 40 : 60, horizontal: isMobile ? 20 : 40),
              color: Colors.green[50],
              child: Center(
                child: Container(
                  padding: EdgeInsets.only(
                    top: isMobile ? 10 : 20,
                    bottom: isMobile ? 40 : 60,
                    left: isMobile ? 20 : 40,
                    right: isMobile ? 20 : 40,
                  ),
                  constraints: BoxConstraints(maxWidth: 1200),
                  child: Column(
                    children: [
                      Text(
                        'OUR BLOG',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Latest News & Insights',
                        style: GoogleFonts.poppins(
                          fontSize: isMobile ? 24 : 30,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Stay updated with the latest trends, insights, and news in technology and digital transformation.',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(21), // 21 corner radius for the image
                        child: Image.asset(
                          'assets/images/img_19.png',
                          height: isMobile ? 180 : 350,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: isMobile ? 180 : 350,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                              ),
                              child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),


        // Update your category chips section:
        // Blog Categories Section
        Container(
          color: Colors.white,
          child: Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: 40, horizontal: isMobile ? 20 : 40),
              constraints: BoxConstraints(maxWidth: 1200),
              child: Column(
                children: [
                  Text(
                    'BROWSE BY CATEGORY',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Explore Topics',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  // Responsive category chips
                 Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildCategoryChip(context,
                          icon: Icons.all_inclusive,
                          label: 'All',
                          isSelected: selectedCategory == 'All',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'All';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.code,
                          label: 'Development',
                          isSelected: selectedCategory == 'Development',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Development';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.design_services,
                          label: 'Design',
                          isSelected: selectedCategory == 'Design',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Design';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.trending_up,
                          label: 'Marketing',
                          isSelected: selectedCategory == 'Marketing',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Marketing';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.security,
                          label: 'Security',
                          isSelected: selectedCategory == 'Security',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Security';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.cloud,
                          label: 'Cloud',
                          isSelected: selectedCategory == 'Cloud',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Cloud';
                              _filterBlogs();
                            });
                          },
                        ),
                        _buildCategoryChip(context,
                          icon: Icons.phone_iphone,
                          label: 'Mobile',
                          isSelected: selectedCategory == 'Mobile',
                          onSelected: () {
                            setState(() {
                              selectedCategory = 'Mobile';
                              _filterBlogs();
                            });
                          },
                        ),
                      ],
                    ),

                  // Show results count
                  const SizedBox(height: 16),
                  Text(
                    '${filteredBlogs.length} ${filteredBlogs.length == 1 ? 'post' : 'posts'} found',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),


// All Blog Posts Section - DYNAMIC
            Container(
              padding: EdgeInsets.symmetric(vertical: 40, horizontal: isMobile ? 20 : 40),
              color: Colors.white,
              child: Column(
                children: [
                  Text(
                    selectedCategory == 'All' ? 'LATEST ARTICLES' : selectedCategory.toUpperCase(),
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    selectedCategory == 'All' ? 'Recent Blog Posts' : '$selectedCategory Articles',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  // Show message if no posts found
                  if (filteredBlogs.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Column(
                        children: [
                          Icon(
                            Icons.article,
                            size: 60,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No posts found in $selectedCategory',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey[500],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Check back later for new content!',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                  // Dynamic blog grid using WRAP for better responsiveness
                    Wrap(
                      spacing: 20, // Horizontal spacing between cards
                      runSpacing: 20, // Vertical spacing between cards
                      alignment: WrapAlignment.start,
                      children: filteredBlogs.map((blog) {
                        // Calculate card width based on screen size
                        final cardWidth = isMobile
                            ? MediaQuery.of(context).size.width - 40 // Full width minus padding
                            : isTablet
                            ? (MediaQuery.of(context).size.width - 80) / 2 - 10 // Two columns for tablet
                            : (MediaQuery.of(context).size.width - 80) / 3 - 14; // Three columns for desktop

                        return SizedBox(
                          width: cardWidth,
                          child: _buildBlogCard(context, blog),
                        );
                      }).toList(),
                    ),

                  const SizedBox(height: 40),
                  if (filteredBlogs.isNotEmpty)
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Implement load more functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(
                        'Load More Articles',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  const SizedBox(height: 40),
                ],
              ),
            ),

            // Newsletter Section
            Container(
              padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 40 : 60, horizontal: isMobile ? 20 : 40),
              color: Colors.blue[50],
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                      vertical: isMobile ? 40 : 60, horizontal: isMobile ? 20 : 40),
                  constraints: BoxConstraints(maxWidth: 1200),
                  child: Column(
                    children: [
                      Icon(
                        Icons.email,
                        size: 40,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'STAY UPDATED',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Subscribe to Our Newsletter',
                        style: GoogleFonts.poppins(
                          fontSize: isMobile ? 22 : 28,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Get the latest articles, news, and insights delivered directly to your inbox.',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      Container(
                        constraints: BoxConstraints(maxWidth: 500),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter your email address',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            suffixIcon: Container(
                              margin: const EdgeInsets.all(4),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context).primaryColor,
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'Subscribe',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer
            _buildFooter(context),
          ],
        ),
      ),
    );
  }
}