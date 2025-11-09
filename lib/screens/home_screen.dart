import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'lessons/html_lesson.dart';
import 'lessons/css_lesson.dart';
import 'lessons/js_lesson.dart';
import 'lessons/dart_lesson.dart';
import 'lessons/flutter_lesson.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _particleController;
  int _hoveredIndex = -1;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  void navigateToLesson(BuildContext context, String skillName) {
    Widget page;
    switch (skillName) {
      case 'HTML':
        page = const HtmlLesson();
        break;
      case 'CSS':
        page = const CssLesson();
        break;
      case 'JavaScript':
        page = const JsLesson();
        break;
      case 'Dart':
        page = const DartLesson();
        break;
      case 'Flutter':
        page = const FlutterLesson();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated Background với nhiều layer
          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(
                      math.cos(_backgroundController.value * 2 * math.pi) * 0.5,
                      math.sin(_backgroundController.value * 2 * math.pi) * 0.5,
                    ),
                    end: Alignment(
                      -math.cos(_backgroundController.value * 2 * math.pi) * 0.5,
                      -math.sin(_backgroundController.value * 2 * math.pi) * 0.5,
                    ),
                    colors: const [
                      Color(0xFF0a0a0a),
                      Color(0xFF1a1a2e),
                      Color(0xFF16213e),
                      Color(0xFF0f3460),
                    ],
                  ),
                ),
              );
            },
          ),

          // Radial Gradients Layer
          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(
                      math.cos(_backgroundController.value * math.pi) * 0.6,
                      math.sin(_backgroundController.value * math.pi) * 0.6,
                    ),
                    radius: 1.5,
                    colors: [
                      const Color(0xFF8A2BE2).withOpacity(0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),

          AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(
                      math.cos(_backgroundController.value * math.pi + 2) * 0.5,
                      math.sin(_backgroundController.value * math.pi + 2) * 0.5,
                    ),
                    radius: 1.2,
                    colors: [
                      const Color(0xFF00BFFF).withOpacity(0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),

          // Floating Particles với nhiều kích thước
          ...List.generate(50, (index) {
            final size = (index % 3 + 2).toDouble();
            final speed = 5 + (index % 5);
            return AnimatedBuilder(
              animation: _particleController,
              builder: (context, child) {
                final progress = (_particleController.value * speed + index * 0.02) % 1;
                final opacity = (1 - progress) * 0.5;
                return Positioned(
                  left: (index * 47.3) % MediaQuery.of(context).size.width,
                  bottom: MediaQuery.of(context).size.height * progress,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(opacity),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(opacity * 0.5),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }),

          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Top Navigation Bar
                _buildNavigationBar(context),

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 40),
                          _buildHeroSection(),
                          const SizedBox(height: 60),
                          _buildSkillsGrid(context),
                          const SizedBox(height: 60),
                          _buildStatsSection(),
                          const SizedBox(height: 40),
                          _buildFooter(),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationBar(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF0a0a0a).withOpacity(0.9),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            ).createShader(bounds),
            child: const Text(
              'LIT',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(width: 40),
          
          // Navigation Links
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildNavLink('Trang chủ'),
                  _buildNavLink('Khóa học'),
                  _buildNavLink('Lộ trình'),
                  _buildNavLink('Giới thiệu'),
                  _buildNavLink('Liên hệ'),
                ],
              ),
            ),
          ),
          
          const SizedBox(width: 20),
          
          // Auth Buttons
          _buildNavButton('Đăng nhập', false),
          const SizedBox(width: 12),
          _buildNavButton('Đăng ký', true),
        ],
      ),
    );
  }

  Widget _buildNavLink(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () {
          // Navigate based on text
          String route = '/';
          switch (text) {
            case 'Khóa học':
              // Stay on home (courses are the skill cards)
              break;
            case 'Lộ trình':
              route = '/roadmap';
              break;
            case 'Giới thiệu':
              route = '/about';
              break;
            case 'Liên hệ':
              route = '/contact';
              break;
          }
          if (route != '/' && text != 'Trang chủ' && text != 'Khóa học') {
            Navigator.pushNamed(context, route);
          }
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildNavButton(String text, bool isPrimary) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        gradient: isPrimary
            ? const LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              )
            : null,
        border: !isPrimary
            ? Border.all(color: const Color(0xFF667eea), width: 2)
            : null,
        borderRadius: BorderRadius.circular(25),
        boxShadow: isPrimary
            ? [
                BoxShadow(
                  color: const Color(0xFF667eea).withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
          ).createShader(bounds),
          child: const Text(
            'Lộ trình học IT chuyên nghiệp',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.2,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Nền tảng học lập trình hiện đại, giúp bạn từ zero đến hero trong ngành IT',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white.withOpacity(0.7),
            height: 1.6,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsGrid(BuildContext context) {
    final skills = [
      {'name': 'HTML', 'icon': '🌐', 'desc': 'Học cấu trúc trang web với HTML5, nền tảng của mọi website hiện đại'},
      {'name': 'CSS', 'icon': '🎨', 'desc': 'Tạo giao diện đẹp mắt với CSS3, animations và responsive design'},
      {'name': 'JavaScript', 'icon': '⚡', 'desc': 'Làm chủ ngôn ngữ lập trình phổ biến nhất thế giới cho web động'},
      {'name': 'Dart', 'icon': '🎯', 'desc': 'Ngôn ngữ hiện đại của Google, tối ưu cho phát triển ứng dụng'},
      {'name': 'Flutter', 'icon': '📱', 'desc': 'Framework đa nền tảng, xây dựng app iOS & Android từ một code base'},
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 32,
            mainAxisSpacing: 32,
            childAspectRatio: 0.95,
          ),
          itemCount: skills.length,
          itemBuilder: (context, index) {
            final skill = skills[index];
            return _buildSkillCard(
              context,
              index,
              skill['name']!,
              skill['icon']!,
              skill['desc']!,
            );
          },
        );
      },
    );
  }

  Widget _buildSkillCard(
    BuildContext context,
    int index,
    String name,
    String icon,
    String description,
  ) {
    final isHovered = _hoveredIndex == index;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = -1),
      child: GestureDetector(
        onTap: () => navigateToLesson(context, name),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            ..translate(0.0, isHovered ? -10.0 : 0.0, 0.0)
            ..scale(isHovered ? 1.02 : 1.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isHovered
                  ? const Color(0xFF667eea).withOpacity(0.5)
                  : Colors.white.withOpacity(0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isHovered
                    ? const Color(0xFF667eea).withOpacity(0.3)
                    : Colors.black.withOpacity(0.1),
                blurRadius: isHovered ? 60 : 20,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                // Glow effect on hover
                if (isHovered)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topLeft,
                          radius: 1.5,
                          colors: [
                            const Color(0xFF667eea).withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF667eea).withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Text(
                          icon,
                          style: const TextStyle(fontSize: 56),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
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

  Widget _buildStatsSection() {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),
      child: Wrap(
        spacing: 60,
        runSpacing: 30,
        alignment: WrapAlignment.spaceAround,
        children: [
          _buildStatItem('10,000+', 'Học viên'),
          _buildStatItem('50+', 'Khóa học'),
          _buildStatItem('98%', 'Hài lòng'),
          _buildStatItem('24/7', 'Hỗ trợ'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ).createShader(bounds),
          child: Text(
            number,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Text(
        '© 2024 LIT - Lộ trình học IT. Designed with ❤️ for developers',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white.withOpacity(0.6),
          fontSize: 14,
        ),
      ),
    );
  }
}