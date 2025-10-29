import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'ServicesPage.dart';
import 'PortfolioPage.dart';
import 'main.dart';
import 'BlogsPage.dart';
import 'ContactPage.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {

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

  Widget _buildTeamMemberCard(BuildContext context, {
    required String name,
    required String position,
    required String image,
    required bool isMobile,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image container with responsive height
          AspectRatio(
            aspectRatio: 3 / 4,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.person,
                      size: isMobile ? 40 : 50,
                      color: Colors.grey[600],
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            child: Column(
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: isMobile ? 4 : 6),
                Text(
                  position,
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 12 : 14,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Updated _buildValueCard widget
  Widget _buildValueCard(BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    // Get screen size to make it responsive
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        constraints: BoxConstraints(
          minHeight: isMobile ? 180 : 200, // Set minimum height
        ),
        padding: const EdgeInsets.all(16), // Reduced from 20 to 16
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: isMobile ? 36 : 44, // Slightly smaller icons
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: isMobile ? 15 : 17, // Slightly smaller font
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1, // Single line for title
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Expanded( // Use Expanded to fill available space
              child: SingleChildScrollView( // Allow scrolling for long text
                physics: const ClampingScrollPhysics(), // Prevent bouncing
                child: Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 12 : 13, // Slightly smaller font
                    color: Colors.grey[600],
                    height: 1.4, // Better line height
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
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
              style: GoogleFonts.poppins(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),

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
              color: Theme.of(context).primaryColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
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
          // Top info bar
          SliverToBoxAdapter(
            child: _buildTopInfoBar(context),
          ),
          SliverToBoxAdapter(
            child: _buildAppBar(context),
          ),

          // About Us Hero Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.grey[50],
              child: Column(
                children: [
                  Text(
                    'ABOUT US',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'We Are Digital Innovators',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'InnovaSpark is a leading IT solutions provider with a passion for innovation and technology. We help businesses transform their digital presence and achieve their goals through cutting-edge solutions.',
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
                      'assets/images/img_22.png',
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

          // Experience Section (from home page)
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    '8 YEARS OF EXPERIENCE',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Preparing For Your Success',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Provide Best IT Solutions',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'We are privileged to work with hundred future thinking awesome business including many of the world\'s top hardware',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  isMobile ? Column(
                    children: [
                      FeatureItem(
                        title: 'Warranty Management',
                        description:
                        'Morem Ipsum is simply dummy text of the printing and typesetting found.',
                      ),
                      const SizedBox(height: 20),
                      FeatureItem(
                        title: 'Quality Control System',
                        description:
                        'Morem Ipsum is simply dummy text of the printing and typesetting found.',
                      ),
                    ],
                  ) : Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FeatureItem(
                              title: 'Warranty Management',
                              description:
                              'Morem Ipsum is simply dummy text of the printing and typesetting found.',
                            ),
                            const SizedBox(height: 20),
                            FeatureItem(
                              title: 'Quality Control System',
                              description:
                              'Morem Ipsum is simply dummy text of the printing and typesetting found.',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Image.asset(
                          'assets/images/main2.jpg',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Our Story Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.white,
              child: Column(
                children: [
                  Text(
                    'OUR STORY',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'How We Started',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  isMobile ? Column(
                    children: [
                      Text(
                        'Founded in 2015',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'InnovaSpark was founded with a vision to revolutionize the IT industry by providing innovative solutions that drive business growth. Our journey began with a small team of passionate developers and has grown into a full-service digital agency.',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Our Mission',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'To empower businesses with cutting-edge technology solutions that enhance their operations, improve customer experiences, and drive sustainable growth in the digital age.',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Image.asset(
                        'assets/Photo.jpeg',
                        fit: BoxFit.cover,
                        height: 450,
                      ),
                    ],
                  ) : Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Founded in 2025',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'InnovaSpark was founded with a vision to revolutionize the IT industry by providing innovative solutions that drive business growth. Our journey began with a small team of passionate developers and has grown into a full-service digital agency.',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 30),
                            Text(
                              'Our Mission',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'To empower businesses with cutting-edge technology solutions that enhance their operations, improve customer experiences, and drive sustainable growth in the digital age.',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Image.asset(
                          'assets/images/Photo.jpeg',
                          fit: BoxFit.cover,
                          height: 400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Team Member Section - Using Wrap instead of GridView (no overflow)
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 30 : 60,
                horizontal: isMobile ? 16 : 40,
              ),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'TEAM MEMBER',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 14 : 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our Awesome Creative Team',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 20 : 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 30),
                  // FIXED: Use Wrap instead of GridView to avoid overflow
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: isMobile ? 15 : 20,
                    runSpacing: isMobile ? 15 : 20,
                    children: [
                      SizedBox(
                        width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                        child: _buildTeamMemberCard(
                          context,
                          name: 'M Umar Sultan',
                          position: 'Founder & CEO',
                          image: 'assets/images/imagA.jpg',
                          isMobile: isMobile,
                        ),
                      ),
                      SizedBox(
                        width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                        child: _buildTeamMemberCard(
                          context,
                          name: 'Abdul Hadi',
                          position: 'CTO',
                          image: 'assets/images/team1.jpg',
                          isMobile: isMobile,
                        ),
                      ),
                      SizedBox(
                        width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                        child: _buildTeamMemberCard(
                          context,
                          name: 'Ali Hassan',
                          position: 'Lead Developer',
                          image: 'assets/images/img_23.png',
                          isMobile: isMobile,
                        ),
                      ),
                      if (!isMobile)
                        SizedBox(
                          width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                          child: _buildTeamMemberCard(
                            context,
                            name: 'Emily Davis',
                            position: 'Creative Director',
                            image: 'assets/images/img_24.png',
                            isMobile: isMobile,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 20 : 40),

                ],
              ),
            ),
          ),

          // Values Section - FIXED
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min, // Added to prevent overflow
                children: [
                  Text(
                    'OUR VALUES',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'What We Stand For',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40), // Reduced from 60 to 40
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 4),
                        childAspectRatio: isMobile ? 1.4 : 1.2, // Adjusted aspect ratio
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        children: [
                          _buildValueCard(context,
                            icon: Icons.lightbulb_outline,
                            title: 'Innovation',
                            description: 'We constantly explore new technologies and approaches to deliver cutting-edge solutions.',
                          ),
                          _buildValueCard(context,
                            icon: Icons.people,
                            title: 'Collaboration',
                            description: 'We believe in the power of teamwork and building strong relationships with our clients.',
                          ),
                          _buildValueCard(context,
                            icon: Icons.thumb_up,
                            title: 'Excellence',
                            description: 'We strive for excellence in everything we do, from code quality to customer service.',
                          ),
                          _buildValueCard(context,
                            icon: Icons.autorenew,
                            title: 'Adaptability',
                            description: 'We adapt to changing technologies and market needs to provide relevant solutions.',
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          // Footer (from home page)
          SliverToBoxAdapter(
            child: _buildFooter(context),
          ),
        ],
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final String title;
  final String description;

  const FeatureItem({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle,
          color: Theme.of(context).primaryColor,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                description,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}