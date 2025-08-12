import 'package:animations/animations.dart';
import 'package:assignment_task/second_screen.dart';
import 'package:flutter/material.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideDownAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _slideDownAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, 0.1),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onGetStarted() {
    _controller.forward();

    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration:
        const Duration(milliseconds: 100),
        pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
        transitionsBuilder:
            (context, animation, secondaryAnimation, child) {
          if (animation.status == AnimationStatus.reverse) {
            return child;
          }
          return SharedAxisTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            transitionType: SharedAxisTransitionType.vertical,
            child: child,
          );
        },
      ),
    ).then((_) {
      _controller.reverse();
    });
  }

  double _responsiveFontSize(
      double screenWidth, double baseFontSize, double minFontSize, double maxFontSize) {
    double calculatedSize = (screenWidth / 400) * baseFontSize;
    return calculatedSize.clamp(minFontSize, maxFontSize);
  }


  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenHeight = mq.size.height;
    final screenWidth = mq.size.width;
    final paddingHorizontal = 24.0;

    final headingFontSize = _responsiveFontSize(screenWidth, 30, 20, 32);
    final subtitleFontSize = _responsiveFontSize(screenWidth, 17, 12, 20);
    final buttonFontSize = _responsiveFontSize(screenWidth, 16, 12, 18);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: paddingHorizontal),
          child: SlideTransition(
            position: _slideDownAnimation,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 60),

                          Column(
                            children: [
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Welcome to the XYZ\nCompany ",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w700,
                                        fontSize: headingFontSize,
                                        color: Colors.black,
                                        height: 1.1,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Explore App",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w700,
                                        fontSize: headingFontSize,
                                        color: const Color(0xFF3A83F1),
                                        height: 1.1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                "Create an account or log in to explore\nabout our app",
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                  fontSize: subtitleFontSize,
                                  color: const Color(0xFF6B6B6B),
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 30),

                          // Image
                          SizedBox(
                            height: screenHeight * 0.35,
                            width: double.infinity,
                            child: Image.asset(
                              'assets/images/SIGNUPIMAGE.jpg',
                              fit: BoxFit.contain,
                            ),
                          ),

                          const SizedBox(height: 60),

                          // Hero button
                          Hero(
                            tag: 'action-button',
                            child: SizedBox(
                              width: screenWidth * 0.5,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF165B7D),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16, horizontal: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                onPressed: _onGetStarted,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Get Started",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        fontSize: buttonFontSize,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward,
                                        color: Colors.white),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
