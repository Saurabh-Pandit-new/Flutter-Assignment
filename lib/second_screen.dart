import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({Key? key}) : super(key: key);

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen>
    with SingleTickerProviderStateMixin {
  final double outerBorderWidth = 4.5;
  final double innerBorderRadius = 30;
  double _panelTopPosition = 0;
  Color _panelColor = Colors.transparent;

  late AnimationController _buttonController;
  late Animation<Offset> _buttonSlideAnimation;

  bool _isFirstBuild = true;

  @override
  void initState() {
    super.initState();

    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _buttonSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 0.35 + 120;

    if (_isFirstBuild) {
      setState(() {
        _panelTopPosition = imageHeight - 40;
      });

      Future.delayed(const Duration(milliseconds: 450), () {
        _buttonController.forward();
      });

      _isFirstBuild = false;
    }
  }


  @override
  void dispose() {
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/signup.jpg',
                height: screenHeight * 0.35,
                fit: BoxFit.contain,
              ),
            ),
          ),

          Positioned(
            top: screenHeight * 0.35 + 80,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.white,
            ),
          ),

          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            top: _panelTopPosition,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.06,
                  vertical: screenHeight * 0.01,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, -3),
                    )
                  ],
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: _buildForm(),
                ),
              ),
            ),
          ),
        ],
      ),

    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: const Text(
            "Sign In To GrowSphere",
            textAlign: TextAlign.center,
            softWrap: false,
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 28,
              color: Color(0xFF082032),
            ),
          ),
        ),
        const SizedBox(height: 24),

        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Email Address",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color(0xFF5B3A29),
            ),
          ),
        ),
        const SizedBox(height: 8),

        Container(
          padding: EdgeInsets.all(outerBorderWidth / 2),
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(innerBorderRadius + outerBorderWidth / 2),
            border: Border.all(
              color: Colors.grey.withOpacity(0.5),
              width: outerBorderWidth,
            ),
            color: Colors.white,
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: "princesskaguya@gmail.co",
              hintStyle: const TextStyle(fontFamily: 'Poppins', color: Colors.black),
              prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF5B3A29)),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(innerBorderRadius),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(innerBorderRadius),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(innerBorderRadius),
                borderSide: BorderSide(color: Colors.grey.shade700, width: 3),
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Password",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color(0xFF5B3A29),
            ),
          ),
        ),
        const SizedBox(height: 8),

        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: TextField(
            obscureText: true,
            decoration: InputDecoration(
              hintText: "Enter your password...",
              hintStyle: const TextStyle(fontFamily: 'Poppins', color: Colors.black),
              prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF5B3A29)),
              suffixIcon: const Icon(Icons.visibility_off_outlined, color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        Hero(
          tag: 'action-button',
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF165B7D),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/home');
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Sign In",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: Colors.white),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        TextButton(
          onPressed: () {},
          child: const Text(
            "Forgot Password",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: Color(0xFF3A83F1),
            ),
          ),
        ),
      ],
    );
  }
}
