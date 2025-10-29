import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smartwayz/ContactPage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'AboutUsPage.dart';
import 'ServicesPage.dart';
import 'PortfolioPage.dart';
import 'BlogsPage.dart';
import 'dart:async';
import 'blog_service.dart';

void main() {
  runApp(const TechITApp());
}

class TechITApp extends StatelessWidget {
  const TechITApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InnovaSpark',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2A5C8D),
          brightness: Brightness.light,
          primary: const Color(0xFF2A5C8D),
          secondary: const Color(0xFF4CAF50),
          surface: const Color(0xFFF5F7FA),
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2A5C8D),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _websiteController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _isSending = false;

  Future<void> _sendEmail() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill at least name and email fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSending = true;
    });

    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'info@innovaspark.co.uk',
      queryParameters: {
        'subject': 'Consultation Request from ${_nameController.text}',
        'body': 'Name: ${_nameController.text}\n'
            'Email: ${_emailController.text}\n'
            'Phone: ${_phoneController.text}\n'
            'Website: ${_websiteController.text}\n'
            'Message: ${_messageController.text}',
      },
    );

    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thank you for contacting us! We will get back to you soon.'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 5),
          ),
        );

        // Clear form
        _nameController.clear();
        _emailController.clear();
        _phoneController.clear();
        _websiteController.clear();
        _messageController.clear();
      } else {
        throw 'Could not launch email';
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error sending email: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isSending = false;
      });
    }
  }
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _messageController.dispose();
    super.dispose();
  }
  final List<String> _heroImages = [
    'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=800',
    'https://images.unsplash.com/photo-1620676045444-279309b293c7?w=800',
    'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=800',
  ];

  final List<Map<String, dynamic>> socialIcons = [
    {'icon': Icons.facebook, 'url': 'https://facebook.com'},
    {'icon': FontAwesomeIcons.linkedin, 'url': 'https://linkedin.com'},
    {'icon': Icons.camera_alt, 'url': 'https://www.instagram.com/innovasparkk/'},

  ];

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentIndex < _heroImages.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 800),
        curve: Curves.fastOutSlowIn,
      );
    });
  }


  Future<void> _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  // Service details for the modal
  final List<Map<String, dynamic>> serviceDetails = [
    {
      'title': 'Marketing Strategy',
      'fullDescription': 'Our comprehensive marketing strategy service helps businesses develop data-driven plans to reach their target audience effectively. We analyze market trends, consumer behavior, and competitive landscape to create strategies that deliver measurable results.',
      'features': [
        'Market research and analysis',
        'Audience segmentation',
        'Channel strategy development',
        'Performance metrics and KPIs',
        'Competitive analysis',
        'ROI measurement'
      ],
      'icon': Icons.analytics,
    },
    {
      'title': 'Interior Design',
      'fullDescription': 'Transform your spaces with our expert interior design services. We create functional, aesthetically pleasing environments that reflect your brand identity and enhance user experience.',
      'features': [
        'Space planning and layout',
        'Color scheme development',
        'Material and furniture selection',
        'Lighting design',
        '3D visualization',
        'Project management'
      ],
      'icon': Icons.design_services,
    },
    {
      'title': 'Digital Services',
      'fullDescription': 'Our digital services encompass web development, mobile apps, and digital transformation solutions. We leverage cutting-edge technologies to build scalable, secure, and user-friendly digital products.',
      'features': [
        'Web development',
        'Mobile app development',
        'E-commerce solutions',
        'UI/UX design',
        'Digital transformation',
        'Maintenance and support'
      ],
      'icon': Icons.devices,
    },
    {
      'title': 'Product Selling',
      'fullDescription': 'Maximize your sales potential with our product selling strategies. We help you optimize your sales funnel, train your sales team, and implement effective techniques to increase conversion rates.',
      'features': [
        'Sales funnel optimization',
        'Sales team training',
        'Pricing strategy',
        'Channel management',
        'Customer retention programs',
        'Performance analytics'
      ],
      'icon': Icons.shopping_cart,
    },
    {
      'title': 'Product Design',
      'fullDescription': 'Our product design service focuses on creating intuitive, user-centered products that solve real problems. We follow a rigorous design process to ensure optimal user experience.',
      'features': [
        'User research',
        'Concept development',
        'Prototyping',
        'Usability testing',
        'Materials selection',
        'Manufacturing guidance'
      ],
      'icon': Icons.architecture,
    },
    {
      'title': 'Social Marketing',
      'fullDescription': 'Amplify your brand presence with our social media marketing services. We develop engaging content strategies, manage social communities, and run targeted ad campaigns to increase brand awareness.',
      'features': [
        'Content strategy',
        'Community management',
        'Paid social advertising',
        'Influencer partnerships',
        'Analytics and reporting',
        'Crisis management'
      ],
      'icon': Icons.share,
    },
  ];

  // Function to show service details in a modal
  void _showServiceDetails(BuildContext context, int index) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 1000;


    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(isMobile ? 16 : 20),
          child: Container(
            width: isMobile ? double.infinity : (isTablet ? 500 : 600),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                serviceDetails[index]['icon'],
                                color: Theme.of(context).primaryColor,
                                size: isMobile ? 24 : 30,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                serviceDetails[index]['title'],
                                style: GoogleFonts.poppins(
                                  fontSize: isMobile ? 20 : 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Service Overview',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    serviceDetails[index]['fullDescription'],
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 14 : 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Key Features',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: List.generate(
                      serviceDetails[index]['features'].length,
                          (i) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Theme.of(context).primaryColor,
                              size: isMobile ? 18 : 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                serviceDetails[index]['features'][i],
                                style: GoogleFonts.poppins(
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Close',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: isMobile ? 14 : 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white.withOpacity(0.8),
            fontSize: 16,
          ),
        ),
      ],
    );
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

  int? _hoveredIndex;

  Widget _buildServiceGridItem({
    required String title,
    required String description,
    required IconData icon,
    required int index,
    required bool isMobile,
    required bool isTablet,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = null),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: _hoveredIndex == index
                ? Colors.black.withOpacity(0.9)
                : Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
            border: _hoveredIndex == index
                ? Border.all(color: Colors.blue, width: 2)
                : null,
          ),
          padding: EdgeInsets.all(isMobile ? 16 : 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: isMobile ? 40 : 50,
                color: _hoveredIndex == index ? Colors.blue : Colors.white,
              ),
              SizedBox(height: isMobile ? 12 : 20),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: _hoveredIndex == index ? Colors.blue : Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: isMobile ? 8 : 10),
              Text(
                description,
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 12 : 14,
                  color: _hoveredIndex == index
                      ? Colors.grey[300]
                      : Colors.grey[400],
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: isMobile ? 12 : 20),
              AnimatedOpacity(
                opacity: _hoveredIndex == index ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: ElevatedButton(
                  onPressed: () => _showServiceDetails(context, index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 24,
                      vertical: isMobile ? 12 : 18,
                    ),
                  ),
                  child: Text(
                    'Read More',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: isMobile ? 12 : 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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

  final List<Map<String, String>> caseStudies = [
    {
      'image': 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400',
      'title': 'Case Study 1',
      'solution': 'E-commerce Platform'
    },
    {
      'image': 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400',
      'title': 'Case Study 2',
      'solution': 'Banking App Solution'
    },
    {
      'image': 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1f?w=400',
      'title': 'Case Study 3',
      'solution': 'Healthcare System'
    },
    {
      'image': 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=400',
      'title': 'Case Study 4',
      'solution': 'Education Portal'
    },
  ];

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

  final List<Map<String, String>> testimonials = [
    {
      'image': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      'name': 'Dapibus Diam',
      'position': 'Founder',
      'quote': 'The team delivered exceptional results that exceeded our expectations.'
    },
    {
      'image': 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400',
      'name': 'Semp Port',
      'position': 'CEO',
      'quote': 'Their technical expertise transformed our business operations completely.'
    },
    {
      'image': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
      'name': 'Eget Nulla',
      'position': 'CTO',
      'quote': 'Reliable and innovative solutions with excellent support.'
    },
  ];

  Widget _buildTestimonialCard(String imagePath, String name, String position, String quote) {
    return SizedBox(
      width: 300,
      height: 300,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        color: Theme.of(context).primaryColor,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(imagePath),
              ),
              const SizedBox(height: 20),
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                position,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                quote,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> blogPosts = [
    {
      'image': 'https://images.unsplash.com/photo-1581291518633-83b4ebd1d83e?w=400',
      'category': 'Tech IT',
      'date': 'January 9, 2025',
      'title': 'The five devices you need to work anytime',
      'excerpt': 'Discover the essential devices for remote work productivity in any environment.',
      'author': 'By Admin'
    },
    {
      'image': 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
      'category': 'Development',
      'date': 'March 15, 2025',
      'title': 'Mobile app design trends for 2022',
      'excerpt': 'Explore the latest trends shaping mobile application design this year.',
      'author': 'By Design Team'
    },
    {
      'image': 'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=400',
      'category': 'Security',
      'date': 'June 22, 2025',
      'title': 'Protecting your digital assets',
      'excerpt': 'Essential cybersecurity practices every business should implement.',
      'author': 'By Security Team'
    },
  ];
  // Updated _buildProcessStep method with proper constraints
  Widget _buildProcessStep(BuildContext context, {
    required String number,
    required String title,
    required String description,
    required bool isMobile,
  }) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: isMobile ? double.infinity : 300,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isMobile ? 50 : 60,
            height: isMobile ? 50 : 60,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            description,
            style: GoogleFonts.poppins(
              fontSize: isMobile ? 12 : 14,
              color: Colors.grey[600],
              height: 1.4,
            ),
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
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
              style: GoogleFonts.poppins(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,),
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
                // Scroll to the Get Quote section
                _scrollController.animateTo(
                  9000,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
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
            // Scroll to the Get Quote section
            _scrollController.animateTo(
              5500,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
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
                      // Using InkWell directly instead of _buildFooterLink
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

    int crossAxisCount;
    if (isMobile) {
      crossAxisCount = 1;
    } else if (isTablet) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 3;
    }

    return Scaffold(
      drawer: isMobile ? _buildMobileMenuDrawer(context) : null,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Top info bar
          SliverToBoxAdapter(
            child: _buildTopInfoBar(context),
          ),
          SliverToBoxAdapter(
            child: _buildAppBar(context),
          ),

          // Hero Section
          SliverToBoxAdapter(
            child: SizedBox(
              height: isMobile ? 450 : 550,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: _heroImages.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(_heroImages[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.7),
                                Colors.black.withOpacity(0.3),
                              ],
                            ),
                          ),
                          padding: EdgeInsets.all(isMobile ? 20 : 40),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'TOTAL SOLUTION HERE',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: isMobile ? 14 : 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                  ),
                                ).animate().fadeIn(duration: 500.ms),
                                const SizedBox(height: 20),
                                Text(
                                  'Best IT solution agency for your Business',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: isMobile ? 28 : 48,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                  ),
                                  textAlign: TextAlign.center,
                                ).animate().fadeIn(delay: 200.ms),
                                const SizedBox(height: 30),
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 20,
                                  runSpacing: 20,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                          Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => const AboutUsPage()),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                        Theme.of(context).primaryColor,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 32, vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: const Text('How It Work',
                                          style:
                                          TextStyle(color: Colors.white)),
                                    ).animate(delay: 400.ms).fadeIn(),
                                    OutlinedButton(
                                      onPressed: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=> const PortfolioPage()));
                                      },
                                      style: OutlinedButton.styleFrom(
                                        side:
                                        const BorderSide(color: Colors.white),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 32, vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: const Text('IT Services',
                                          style:
                                          TextStyle(color: Colors.white)),
                                    ).animate(delay: 600.ms).fadeIn(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _heroImages.asMap().entries.map((entry) {
                        return GestureDetector(
                          onTap: () => _pageController.animateToPage(
                            entry.key,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          ),
                          child: Container(
                            width: 10,
                            height: 10,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentIndex == entry.key
                                  ? Theme.of(context).primaryColor
                                  : Colors.grey.withOpacity(0.4),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
// Services Section - FIXED: Consistent heights with original descriptions
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 30 : 60,
                horizontal: isMobile ? 16 : 40,
              ),
              child: Column(
                children: [
                  Text(
                    'Our Services',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 14 : 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'What We Offer',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  // FIXED: Using Wrap with consistent heights
                  LayoutBuilder(
                    builder: (context, constraints) {
                      // Calculate consistent height based on the longest content
                      final cardHeight = isMobile ? 220 : 240;

                      return Wrap(
                        alignment: WrapAlignment.center,
                        spacing: isMobile ? 16 : 20,
                        runSpacing: isMobile ? 16 : 20,
                        children: [
                          SizedBox(
                            width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                            height: cardHeight.toDouble(),
                            child: HoverServiceCard(
                              title: 'Provide all kind of IT Services',
                              description: 'Comprehensive IT solutions tailored to your business needs',
                              icon: Icons.computer,
                              color: const Color(0xFF4285F4),
                              isMobile: isMobile,
                            ),
                          ),
                          SizedBox(
                            width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                            height: cardHeight.toDouble(),
                            child: HoverServiceCard(
                              title: 'Solution For All IT Security',
                              description: 'Protect your business from cyber threats with our security solutions',
                              icon: Icons.security,
                              color: const Color(0xFF4285F4),
                              isMobile: isMobile,
                            ),
                          ),
                          SizedBox(
                            width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                            height: cardHeight.toDouble(),
                            child: HoverServiceCard(
                              title: 'All IT Consultancy Solution',
                              description: 'Expert advice to optimize your IT infrastructure',
                              icon: Icons.people,
                              color: const Color(0xFF4285F4),
                              isMobile: isMobile,
                            ),
                          ),
                          SizedBox(
                            width: isMobile ? double.infinity : (isTablet ? 300 : 280),
                            height: cardHeight.toDouble(),
                            child: HoverServiceCard(
                              title: 'Best Experience Engineer',
                              description: 'Custom software and hardware engineering services',
                              icon: Icons.engineering,
                              color: const Color(0xFF4285F4),
                              isMobile: isMobile,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 30),

                ],
              ),
            ),
          ),

          //Services Grid Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 30 : 60,
                  horizontal: isMobile ? 12 : 30
              ),
              decoration: BoxDecoration(
                color: Colors.black,
                image: DecorationImage(
                  image: const NetworkImage(
                      'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800'
                  ),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.7),
                    BlendMode.dstATop,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'SERVICES',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Provide Exclusive Services',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 20 : 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isMobile ? 30 : 50),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: isMobile ? 1.1 : 0.9,
                    crossAxisSpacing: isMobile ? 12 : 20,
                    mainAxisSpacing: isMobile ? 12 : 20,
                    children: [
                      _buildServiceGridItem(
                        title: 'Marketing Strategy',
                        description: 'Data-driven marketing plans to reach your target audience effectively and deliver measurable results.',
                        icon: Icons.analytics,
                        index: 0,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                      _buildServiceGridItem(
                        title: 'Interior Design',
                        description: 'Transform your spaces with functional, aesthetically pleasing environments that reflect your brand identity.',
                        icon: Icons.design_services,
                        index: 1,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                      _buildServiceGridItem(
                        title: 'Digital Services',
                        description: 'Web development, mobile apps, and digital transformation solutions that drive business growth.',
                        icon: Icons.devices,
                        index: 2,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                      _buildServiceGridItem(
                        title: 'Product Selling',
                        description: 'Optimize your sales funnel and implement effective techniques to increase conversion rates.',
                        icon: Icons.shopping_cart,
                        index: 3,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                      _buildServiceGridItem(
                        title: 'Product Design',
                        description: 'Create intuitive, user-centered products that solve real problems with optimal user experience.',
                        icon: Icons.architecture,
                        index: 4,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                      _buildServiceGridItem(
                        title: 'Social Marketing',
                        description: 'Amplify your brand presence with engaging content strategies and targeted ad campaigns.',
                        icon: Icons.share,
                        index: 5,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 30 : 40),
                  // Call to action button
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 24 : 40,
                          vertical: isMobile ? 14 : 16
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'VIEW ALL SERVICES',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 14 : 16,
                      ),
                    ),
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
// Features Case Study Section - Fixed with Wrap
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.only(
                top: isMobile ? 30 : 60,
                bottom: isMobile ? 40 : 80,
                left: isMobile ? 16 : 40,
                right: isMobile ? 16 : 40,
              ),
              color: Colors.white,
              child: Column(
                children: [
                  Text(
                    'FEATURES CASE',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 14 : 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our Latest Case Study\nFor Your Business',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  // FIXED: Using Wrap instead of ListView for better responsiveness
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20),
                    child: Wrap(
                      direction: Axis.horizontal,
                      spacing: isMobile ? 15 : 20,
                      children: caseStudies.map((caseStudy) {
                        return SizedBox(
                          width: isMobile ? 260 : 280,
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              height: isMobile ? 200 : 250, // Responsive height
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                  image: NetworkImage(caseStudy['image']!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.8),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                                padding: EdgeInsets.all(isMobile ? 16 : 20),
                                alignment: Alignment.bottomLeft,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      caseStudy['title']!,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: isMobile ? 12 : 14,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      caseStudy['solution']!,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: isMobile ? 16 : 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: isMobile ? 20 : 30),
                ],
              ),
            ),
          ),

// Working Process Section - Fixed overflow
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
                    'WORKING PROCESS',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 14 : 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our Working Process',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 22 : 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  // Responsive layout
                  isMobile ? Column(
                    children: [
                      _buildProcessStep(
                        context,
                        number: '1',
                        title: 'Select A Project',
                        description: 'We analyze your requirements and define project scope with cutting-edge technology solutions.',
                        isMobile: isMobile,
                      ),
                      SizedBox(height: isMobile ? 20 : 30),
                      _buildProcessStep(
                        context,
                        number: '2',
                        title: 'Project Analysis',
                        description: 'Our experts conduct thorough analysis to create optimal digital strategies for your business.',
                        isMobile: isMobile,
                      ),
                      SizedBox(height: isMobile ? 20 : 30),
                      _buildProcessStep(
                        context,
                        number: '3',
                        title: 'Deliver Results',
                        description: 'We implement solutions and deliver measurable results that drive your business growth.',
                        isMobile: isMobile,
                      ),
                    ],
                  ) : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildProcessStep(
                          context,
                          number: '1',
                          title: 'Select Project',
                          description: 'We analyze requirements and define project scope with innovative solutions.',
                          isMobile: isMobile,
                        ),
                      ),
                      SizedBox(width: isMobile ? 20 : 30),
                      Expanded(
                        child: _buildProcessStep(
                          context,
                          number: '2',
                          title: 'Project Analysis',
                          description: 'Thorough analysis to create optimal digital strategies for business growth.',
                          isMobile: isMobile,
                        ),
                      ),
                      SizedBox(width: isMobile ? 20 : 30),
                      Expanded(
                        child: _buildProcessStep(
                          context,
                          number: '3',
                          title: 'Deliver Results',
                          description: 'Implementation of solutions that deliver measurable business outcomes.',
                          isMobile: isMobile,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
// Stats Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 40 : 80,
                horizontal: isMobile ? 16 : 40,
              ),
              color: Theme.of(context).primaryColor,
              child: isMobile
                  ? Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.phone, color: Colors.white, size: 30),
                      const SizedBox(width: 10),
                      Expanded( // Added Expanded to prevent text overflow
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '+44 7427 317090',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'To make requests for the further information',
                              style: GoogleFonts.poppins(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'We have the technology and industry expertise to develop solutions that can connect people and businesses across variety of mobile devices.',
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const SizedBox(height: 40),
                  SizedBox( // Wrapped GridView with SizedBox to give it constraints
                    height: 300, // Adjust height as needed
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1.5,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        _buildStatItem('12K', 'Happy Clients'),
                        _buildStatItem('1160+', 'Account Number'),
                        _buildStatItem('15K', 'Finished Projects'),
                        _buildStatItem('800+', 'Win Awards'),
                      ],
                    ),
                  ),
                ],
              )
                  : Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.phone, color: Colors.white, size: 30),
                            const SizedBox(width: 10),
                            Expanded( // Added Expanded
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '+44 7427 317090',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'To make requests for the further information',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'We have the technology and industry expertise to develop solutions that can connect people and businesses across variety of mobile devices.',
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1.5,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        _buildStatItem('12K', 'Happy Clients'),
                        _buildStatItem('1160+', 'Account Number'),
                        _buildStatItem('15K', 'Finished Projects'),
                        _buildStatItem('800+', 'Win Awards'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Testimonial Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 80, horizontal: isMobile ? 16 : 40),
              color: Colors.white,
              child: Column(
                children: [
                  Text(
                    'TESTIMONIAL',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'What Says\nOur Happy Clients',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'We take pride in our work and the relationships we build with our clients',
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),
                  SizedBox(
                    height: 300,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: testimonials.length,
                      itemBuilder: (context, index) {
                        final testimonial = testimonials[index];
                        return _buildTestimonialCard(
                          testimonial['image']!,
                          testimonial['name']!,
                          testimonial['position']!,
                          testimonial['quote']!,
                        );
                      },
                      separatorBuilder: (context, index) => const SizedBox(width: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Get Quote Section
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 40 : 80,
                  horizontal: isMobile ? 16 : 40
              ),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'GET QUOTE',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Make An\nFree Consultant',
                    style: GoogleFonts.poppins(
                      fontSize: isMobile ? 28 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  isMobile ? Column(
                    children: [
                      TextField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Email Address',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _phoneController,
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _websiteController,
                        decoration: InputDecoration(
                          labelText: 'Website',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _messageController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          labelText: 'Write a Message',
                          filled: true,
                          fillColor: Colors.white,
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _isSending ? null : _sendEmail,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: _isSending
                            ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : Text(
                          'Free Consultancy',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ) : Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                labelText: 'Name',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: _emailController,
                              decoration: InputDecoration(
                                labelText: 'Email Address',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: _phoneController,
                              decoration: InputDecoration(
                                labelText: 'Phone Number',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: _websiteController,
                              decoration: InputDecoration(
                                labelText: 'Website',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Column(
                          children: [
                            TextField(
                              controller: _messageController,
                              maxLines: 5,
                              decoration: InputDecoration(
                                labelText: 'Write a Message',
                                filled: true,
                                fillColor: Colors.white,
                                alignLabelWithHint: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: _isSending ? null : _sendEmail,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: _isSending
                                  ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                                  : Text(
                                'Free Consultancy',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

// Blog Section - Dynamic with BlogService and increased height
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 30 : 60,
                horizontal: isMobile ? 16 : (isTablet ? 24 : 40),
              ),
              color: Colors.white,
              child: Column(
                children: [
                  // Header section - responsive layout
                  if (isMobile)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'LATEST ARTICLE',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'See Our Latest\nBlog Posts',
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const BlogsPage()),
                              );
                            },
                            child: Text(
                              'See All Blogs →',
                              style: GoogleFonts.poppins(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'LATEST ARTICLE',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'See Our Latest\nBlog Posts',
                                style: GoogleFonts.poppins(
                                  fontSize: isTablet ? 28 : 36,
                                  fontWeight: FontWeight.bold,
                                  height: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const BlogsPage()),
                            );
                          },
                          child: Text(
                            'See All Blogs →',
                            style: GoogleFonts.poppins(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: isTablet ? 14 : 16,
                            ),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 40),

                  // Blog posts - Using dynamic data from BlogService with increased height
                  LayoutBuilder(
                    builder: (context, constraints) {
                      // Get latest blogs from service
                      final latestBlogs = BlogService().getLatestBlogs(count: 3);

                      // INCREASED CARD HEIGHT
                      final cardHeight = isMobile ? 480 : (isTablet ? 460 : 440);

                      return Wrap(
                        alignment: WrapAlignment.center,
                        spacing: isMobile ? 16 : 20,
                        runSpacing: isMobile ? 16 : 20,
                        children: latestBlogs.map((blog) => SizedBox(
                          width: isMobile ? double.infinity : (isTablet ? 320 : 350), // Slightly increased width
                          height: cardHeight.toDouble(),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const BlogsPage()),
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(isMobile ? 16 : 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Blog image - INCREASED HEIGHT
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Container(
                                        height: isMobile ? 200 : (isTablet ? 180 : 200), // Increased image height
                                        width: double.infinity,
                                        color: Colors.grey[200],
                                        child: blog.image.isNotEmpty
                                            ? Image.asset(
                                          blog.image,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Icon(
                                              Icons.image,
                                              size: 50, // Increased icon size
                                              color: Colors.grey[400],
                                            );
                                          },
                                        )
                                            : Icon(
                                          Icons.image,
                                          size: 50, // Increased icon size
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 20), // Increased spacing

                                    // Category and date
                                    Text(
                                      '${blog.category} / ${blog.date}',
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontSize: isMobile ? 12 : 13, // Slightly larger font
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    const SizedBox(height: 12), // Increased spacing

                                    // Blog title
                                    Text(
                                      blog.title,
                                      style: GoogleFonts.poppins(
                                        fontSize: isMobile ? 18 : (isTablet ? 19 : 20), // Larger title
                                        fontWeight: FontWeight.bold,
                                        height: 1.3,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    const SizedBox(height: 12), // Increased spacing

                                    // Blog excerpt - Expanded to fill remaining space with more lines
                                    Expanded(
                                      child: Text(
                                        blog.excerpt,
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey[600],
                                          fontSize: isMobile ? 14 : 15, // Larger excerpt text
                                          height: 1.5, // Better line height
                                        ),
                                        maxLines: 4, // Increased from 3 to 4 lines
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),

                                    const SizedBox(height: 16), // Increased spacing

                                    // Author only (removed Read More)
                                    Text(
                                      blog.author,
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontSize: isMobile ? 12 : 13, // Slightly larger
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )).toList(),
                      );
                    },
                  ),

                  // "See All" button for all screen sizes
                  Padding(
                    padding: EdgeInsets.only(top: isMobile ? 30 : 40),
                    child: SizedBox(
                      width: isMobile ? double.infinity : null,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const BlogsPage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 24 : 32,
                            vertical: isMobile ? 16 : 18, // Increased button height
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'View All Blog Posts',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: isMobile ? 15 : 17, // Larger button text
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Footer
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

class HoverServiceCard extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool isMobile;

  const HoverServiceCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.isMobile,
  });

  @override
  State<HoverServiceCard> createState() => _HoverServiceCardState();
}

class _HoverServiceCardState extends State<HoverServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: _isHovered ? widget.color : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(widget.isMobile ? 12 : 16), // Reduced padding
          constraints: BoxConstraints(
            minHeight: widget.isMobile ? 160 : 180, // Reduced min height
            maxWidth: widget.isMobile ? double.infinity : 280, // Limit width
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon container
              Container(
                width: widget.isMobile ? 40 : 50, // Reduced size
                height: widget.isMobile ? 40 : 50, // Reduced size
                decoration: BoxDecoration(
                  color: _isHovered ? Colors.white : widget.color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.icon,
                  size: widget.isMobile ? 20 : 24, // Reduced size
                  color: _isHovered ? widget.color : Colors.grey[800],
                ),
              ),
              SizedBox(height: widget.isMobile ? 8 : 12), // Reduced spacing
              // Title - Always visible
              Text(
                widget.title,
                style: GoogleFonts.poppins(
                  fontSize: widget.isMobile ? 14 : 16, // Reduced font size
                  fontWeight: FontWeight.bold,
                  color: _isHovered ? Colors.white : Colors.grey[800],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: widget.isMobile ? 6 : 8), // Reduced spacing
              // Description - Only visible on hover
              if (_isHovered)
                Text(
                  widget.description,
                  style: GoogleFonts.poppins(
                    fontSize: widget.isMobile ? 11 : 12, // Reduced font size
                    color: Colors.white,
                    height: 1.3, // Reduced line height
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3, // Limited lines
                  overflow: TextOverflow.ellipsis,
                ),
              if (_isHovered) SizedBox(height: widget.isMobile ? 8 : 12),
            ],
          ),
        ),
      ),
    );
  }
}