import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'ServicesPage.dart';
import 'main.dart';
import 'BlogsPage.dart';
import 'ContactPage.dart';
import 'AboutUsPage.dart';
import 'dart:async';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {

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

  String selectedFilter = 'All Projects';

  // Sample project data with correct categories
  final List<Project> projects = [
    Project(
      'E-commerce Platform',
      'assets/images/img_3.jpg',
      'Web Development',
      'A fully responsive e-commerce platform with secure payment integration, inventory management, and customer analytics. Built with modern technologies to provide seamless shopping experience.',
      ['assets/images/img_3.jpg', 'assets/images/img_4.jpg', 'assets/images/img_5.jpg'],
    ),
    Project(
      'Smart Tailoring App',
      'assets/images/img_6.png',
      'Mobile Apps',
      'A secure Smart Tailoring App with auto measurement, order management, and advanced AI tools. Features real-time notifications and advanced security measures.',
      ['assets/images/img_6.png', 'assets/images/img_7.png', 'assets/images/img_8.png'],
    ),
    Project(
      'Auto Challan Generated Portal',
      'assets/images/img.png',
      'Web Development',
      'A comprehensive automated traffic challan management system with auto challan generation using cameras. Includes violation detection of vehicles',
      ['assets/images/img.png', 'assets/images/img_1.png', 'assets/images/img_2.png'],
    ),
    Project(
      'AI-powered IDS platform',
      'assets/images/img_9.png',
      'Desktop Application',
      'An intelligent Intrusion Detection System (IDS) that monitors network traffic, detects suspicious activities, and prevents potential security breaches. It supports real-time threat analysis, alert generation, and integrates AI for anomaly detection and adaptive learning.',
      ['assets/images/img_9.png', 'assets/images/img_10.png', 'assets/images/img_11.png'],
    ),
    Project(
      'Fitness Tracking App',
      'assets/images/img_3.png',
      'Mobile Apps',
      'A health and fitness application with workout plans, progress tracking, and social sharing features. Integrates with wearable devices and provides personalized recommendations.',
      ['assets/images/img_3.png', 'assets/images/img_4.png', 'assets/images/img_5.png'],
    ),
    Project(
      'SpeakSigns – AI-Based Sign Language Translation',
      'assets/images/img_15.png',
      'Mobile App',
      'A user-friendly communication app designed for mute and deaf individuals. It translates sign language into text or speech and converts spoken words into sign visuals, enabling smooth two-way communication between hearing and non-hearing people.',
      ['assets/images/img_15.png', 'assets/images/img_16.png', 'assets/images/img_17.png'],
    ),
    Project(
      'E-commerce Store',
      'assets/images/img_6.jpg',
      'E-commerce',
      'A modern e-commerce store with advanced filtering, wishlist, and real-time inventory management. Features personalized recommendations and multiple payment options.',
      ['assets/images/img_6.jpg', 'assets/images/img_7.jpg', 'assets/images/img_8.jpg'],
    ),
    Project(
      'Smart Mobile Scanner App',
      'assets/images/img_12.png',
      'Mobile Apps',
      'A comprehensive Smart Mobile Scanner application with multiple controls, Parental controls, and mobile scanning. Includes Wifi_scan  on base of location and Call history with block and unblock contacts.',
      ['assets/images/img_12.png', 'assets/images/img_13.png', 'assets/images/img_14.png'],
    ),
  ];

  List<Project> get filteredProjects {
    if (selectedFilter == 'All Projects') return projects;
    return projects.where((project) => project.category == selectedFilter).toList();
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
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, Project project) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      width: isMobile ? double.infinity : 350,
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image container with dynamic fitting
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                color: Colors.grey[50], // Background color for portrait images
              ),
              child: FutureBuilder<double>(
                future: _getImageAspectRatio(project.imagePath),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Container(
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  final double aspectRatio = snapshot.data ?? 1.0;
                  final bool isPortrait = aspectRatio < 0.4; // Adjust threshold as needed

                  return ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    child: Stack(
                      children: [
                        // Background for portrait images
                        if (isPortrait) Container(color: Colors.grey[50]),

                        // Image with proper fitting
                        Center(
                          child: Image.asset(
                            project.imagePath,
                            fit: isPortrait ? BoxFit.contain : BoxFit.cover,
                            width: isPortrait ? null : double.infinity,
                            height: isPortrait ? null : double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Rest of your card content remains the same
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(project.category),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      project.category,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: _getCategoryTextColor(project.category),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    project.title,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    project.description,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _showProjectDetails(context, project);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'View Project',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0);
  }
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Web Development':
        return Colors.blue.withOpacity(0.1);
      case 'Mobile Apps':
        return Colors.green.withOpacity(0.1);
      case 'UI/UX Design':
        return Colors.purple.withOpacity(0.1);
      case 'E-commerce':
        return Colors.orange.withOpacity(0.1);
      default:
        return Theme.of(context).primaryColor.withOpacity(0.1);
    }
  }

  Color _getCategoryTextColor(String category) {
    switch (category) {
      case 'Web Development':
        return Colors.blue;
      case 'Mobile Apps':
        return Colors.green;
      case 'UI/UX Design':
        return Colors.purple;
      case 'E-commerce':
        return Colors.orange;
      default:
        return Theme.of(context).primaryColor;
    }
  }

  void _showProjectDetails(BuildContext context, Project project) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 900;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: FutureBuilder<double>(
            future: _getImageAspectRatio(project.imagePath),
            builder: (context, snapshot) {
              final aspectRatio = snapshot.data ?? 0.6;
              final bool isPortrait = aspectRatio < 0.8;

              return ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.95,
                  maxWidth: isMobile
                      ? double.infinity
                      : (isPortrait
                      ? (isTablet ? 400 : 400)  // Narrower for mobile apps (portrait)
                      : (isTablet ? 700 : 850)  // Wider for web projects (landscape)
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header with close button
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                project.title,
                                style: GoogleFonts.poppins(
                                  fontSize: isMobile ? 20 : 24,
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

                      // Image Gallery with proper sizing for mobile apps
                      Container(
                        height: isMobile ? 300 : 300,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: PageView.builder(
                            itemCount: project.galleryImages.length,
                            itemBuilder: (context, index) {
                              return FutureBuilder<double>(
                                future: _getImageAspectRatio(project.galleryImages[index]),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                    return Container(
                                      color: Colors.grey[200],
                                      child: const Center(child: CircularProgressIndicator()),
                                    );
                                  }

                                  final double imageAspectRatio = snapshot.data ?? 0.6;
                                  final bool imageIsPortrait = imageAspectRatio < 0.8;

                                  return Container(
                                    color: Colors.grey[100],
                                    child: Stack(
                                      children: [
                                        // Center the image properly based on orientation
                                        Center(
                                          child: Container(
                                            constraints: BoxConstraints(
                                              maxWidth: imageIsPortrait
                                                  ? (isMobile ? 250 : 300) // Narrower for portrait (mobile apps)
                                                  : double.infinity, // Full width for landscape (web projects)
                                              maxHeight: isMobile ? 300 : 400,
                                            ),
                                            child: Image.asset(
                                              project.galleryImages[index],
                                              fit: imageIsPortrait ? BoxFit.contain : BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Project Details
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                                decoration: BoxDecoration(
                                  color: _getCategoryColor(project.category),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  project.category,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: _getCategoryTextColor(project.category),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                project.description,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Theme.of(context).primaryColor,
                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      child: Text(
                                        'Launch Project',
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        side: BorderSide(color: Theme.of(context).primaryColor),
                                      ),
                                      child: Text(
                                        'Close',
                                        style: GoogleFonts.poppins(
                                          color: Theme.of(context).primaryColor,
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
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

// Helper function to get image aspect ratio
  Future<double> _getImageAspectRatio(String imagePath) async {
    try {
      final Image image = Image.asset(imagePath);
      final Completer<Size> completer = Completer<Size>();
      image.image.resolve(const ImageConfiguration()).addListener(
        ImageStreamListener((ImageInfo info, bool _) {
          completer.complete(Size(
            info.image.width.toDouble(),
            info.image.height.toDouble(),
          ));
        }),
      );
      final Size size = await completer.future;
      return size.width / size.height;
    } catch (e) {
      return 1.0; // Default aspect ratio if there's an error
    }
  }

  Widget _buildFilterChip(String label, IconData icon) {
    return FilterChip(
      avatar: CircleAvatar(
        backgroundColor: Colors.transparent,
        child: Icon(icon, size: 16, color: selectedFilter == label ? Colors.white : Theme.of(context).primaryColor),
      ),
      label: Text(
        label,
        style: GoogleFonts.poppins(
          color: selectedFilter == label ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
      selected: selectedFilter == label,
      onSelected: (bool value) {
        setState(() {
          selectedFilter = label;
        });
      },
      selectedColor: Theme.of(context).primaryColor,
      checkmarkColor: Colors.white,
      backgroundColor: Colors.grey[100],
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
              style: GoogleFonts.poppins(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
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
              style: GoogleFonts.poppins(),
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
              MaterialPageRoute(builder: (context) => const BlogsPage()),
            );
          },
          child: Text(
            'Blog',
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

    return Scaffold(
      drawer: isMobile ? _buildMobileMenuDrawer(context) : null,
      body: CustomScrollView(
        slivers: [
          // AppBar
      // AppBar
      // Top info bar
      SliverToBoxAdapter(
      child: _buildTopInfoBar(context),
             ),
    SliverToBoxAdapter(
    child: _buildAppBar(context),
    ),

          // Portfolio Hero Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.grey[50],
              child: Column(
                children: [
                  Text(
                    'OUR PORTFOLIO',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Discover Our Work',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Explore our successful projects and see how we\'ve helped businesses transform their digital presence with innovative solutions.',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/img_18.png',
                      height: isMobile ? 200 : 400,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: isMobile ? 200 : 400,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Icon(Icons.image, size: 50, color: Colors.grey[400]),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Portfolio Filters Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 40, horizontal: isMobile ? 16 : 40),
              color: Colors.white,
              child: Column(
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildFilterChip('All Projects', Icons.all_inclusive),
                      _buildFilterChip('Web Development', Icons.web),
                      _buildFilterChip('Mobile Apps', Icons.phone_android),
                      _buildFilterChip('UI/UX Design', Icons.design_services),
                      _buildFilterChip('E-commerce', Icons.shopping_cart),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Showing ${filteredProjects.length} projects in "$selectedFilter"',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Portfolio Projects Section - Using Wrap instead of GridView
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 0, horizontal: isMobile ? 16 : 40),
              color: Colors.white,
              child: Column(
                children: [
                  if (filteredProjects.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 80),
                      child: Column(
                        children: [
                          Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
                          const SizedBox(height: 20),
                          Text(
                            'No projects found in "$selectedFilter"',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Try selecting a different category',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      alignment: WrapAlignment.center,
                      children: filteredProjects.map((project) => _buildProjectCard(context, project)).toList(),
                    ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Load More Projects',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),

          // Client Testimonials Section - Also using Wrap
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'CLIENT TESTIMONIALS',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'What Our Clients Say',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),
                  Wrap(
                    spacing: 25,
                    runSpacing: 25,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildTestimonialCard(
                        name: 'Sarah Johnson',
                        position: 'CEO, TechSolutions Inc.',
                        content: 'InnovaSpark delivered an exceptional e-commerce platform that has significantly increased our online sales. Their attention to detail and technical expertise exceeded our expectations.',
                        rating: 5,
                      ),
                      _buildTestimonialCard(
                        name: 'Michael Chen',
                        position: 'Director, HealthPlus',
                        content: 'The healthcare portal developed by InnovaSpark has streamlined our operations and improved patient engagement. The team was professional and delivered on time.',
                        rating: 5,
                      ),
                      _buildTestimonialCard(
                        name: 'Emily Rodriguez',
                        position: 'Founder, EduLearn',
                        content: 'Working with InnovaSpark was a great experience. They understood our vision for the education platform and brought it to life with innovative features.',
                        rating: 4,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Call to Action Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Theme.of(context).primaryColor,
              child: Column(
                children: [
                  Text(
                    'READY TO START YOUR PROJECT?',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Let\'s Create Something Amazing Together',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Contact us today to discuss your project and how we can help bring your ideas to life with our expertise and innovative solutions.',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Start a Project',
                          style: GoogleFonts.poppins(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white),
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'View Services',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Footer (same as before)
          SliverToBoxAdapter(
            child: _buildFooter(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialCard({
    required String name,
    required String position,
    required String content,
    required int rating,
  }) {
    return Container(
      width: 350,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ...List.generate(5, (index) => Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 20,
                  )),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                content,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                position,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Project {
  final String title;
  final String imagePath;
  final String category;
  final String description;
  final List<String> galleryImages;

  Project(this.title, this.imagePath, this.category, this.description, this.galleryImages);
}