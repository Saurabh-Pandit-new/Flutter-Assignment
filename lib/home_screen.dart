import 'package:assignment_task/do_awaited.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late TabController _tabController1;
  late TabController _tabController2;

  int _bottomNavIndex = 0;

  final Color _lightBlue = const Color(0xFF2A587D);

  @override
  void initState() {
    super.initState();
    _tabController1 = TabController(length: 3, vsync: this);
    _tabController2 = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController1.dispose();
    _tabController2.dispose();
    super.dispose();
  }

  Widget _buildSegmentedTabBar({
    required TabController controller,
    required List<String> tabs,
    required double width,
  }) {
    final double tabWidth = width / tabs.length;
    final screenWidth = MediaQuery.of(context).size.width;

    double responsiveFontSize = (screenWidth / 400) * 11;
    responsiveFontSize = responsiveFontSize.clamp(10, 16);

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6F8),
        borderRadius: BorderRadius.circular(50),
      ),
      child: TabBar(
        controller: controller,
        labelColor: _lightBlue,
        unselectedLabelColor: Colors.black54,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color.fromARGB(25, 0, 0, 0),
              offset: Offset(0, 1),
              blurRadius: 3,
            ),
          ],
        ),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: responsiveFontSize,
          fontFamily: 'Poppins',
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: responsiveFontSize,
          fontFamily: 'Poppins',
        ),
        tabs: tabs
            .map(
              (tab) => Tab(
            child: Container(
              alignment: Alignment.center,
              width: tabWidth,
              child: Text(tab),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: _lightBlue),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildCustomBottomNavigationBar(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final activeColor = _lightBlue;
    final inactiveColor = const Color(0xFF9BA8BA);

    final List<Map<String, dynamic>> items = [
      {'icon': Icons.home, 'label': 'Home'},
      {'icon': Icons.account_balance_wallet_outlined, 'label': 'Wallet'},
      {'icon': Icons.pie_chart_outline, 'label': 'Stats'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];

    return Container(
      color: const Color(0xFFF8F6FF),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final bool isSelected = index == _bottomNavIndex;
          double itemWidth = isSelected ? screenWidth * 0.35 : screenWidth * 0.15;

          return GestureDetector(
            onTap: () {
              setState(() {
                _bottomNavIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: itemWidth,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: isSelected
                  ? BoxDecoration(
                color: activeColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              )
                  : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[index]['icon'],
                    size: 28,
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                  if (isSelected) ...[
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        items[index]['label'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: activeColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveFontSize = (screenWidth / 400) * 12;
    responsiveFontSize = responsiveFontSize.clamp(10, 16);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          _lightBlue,
                          _lightBlue.withOpacity(0.9),
                          _lightBlue.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(color: Colors.white),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: screenHeight * 0.01,
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: screenHeight * 0.25,
                      child: Stack(
                        children: [
                          Positioned(
                            top: screenHeight * 0.05,
                            left: 0,
                            right: screenWidth * 0.025,
                            child: Center(
                              child: const Text(
                                "Welcome Back",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: screenHeight * 0.05,
                            right: 0,
                            child: CircleAvatar(
                              radius: screenWidth * 0.06,
                              backgroundColor: Colors.white,
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/profile_image.jpeg',
                                  width: screenWidth * 0.12,
                                  height: screenWidth * 0.12,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: screenHeight * 0.11,
                            left: 0,
                            right: 0,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(top: screenHeight * 0.020),
                              child: const Text(
                                "Dashboard",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Transform.translate(
                      offset: Offset(0, -screenHeight * 0.060),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.015,
                            horizontal: screenWidth * 0.02),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x22000000),
                              blurRadius: 15,
                              spreadRadius: 1,
                              offset: Offset(0, 2),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: screenWidth * 0.7,
                              child: _buildSegmentedTabBar(
                                controller: _tabController1,
                                tabs: const ['Import', 'Customer', 'CRM'],
                                width: screenWidth * 0.7,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.01),
                            GridView.count(
                              crossAxisCount: 4,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 1,
                              children: [
                                _buildGridItem(
                                  Icons.receipt_long,
                                  "Do Awaited",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const DoAwaited()),
                                    );
                                  },
                                ),
                                _buildGridItem(Icons.lightbulb_circle_outlined,
                                    "Out Of\nCharge"),
                                _buildGridItem(Icons.local_shipping_outlined,
                                    "Delivery\nPlanning"),
                                _buildGridItem(
                                    Icons.local_shipping, "Shipment\nDispatch"),
                                _buildGridItem(Icons.description_outlined, "DMS"),
                                _buildGridItem(
                                    Icons.task_alt_outlined, "Additional\nExpense"),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.only(top: screenHeight * 0.0005),
                      padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.01,
                          horizontal: screenWidth * 0.02),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x22000000),
                            blurRadius: 15,
                            spreadRadius: 1,
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            width: screenWidth * 0.7,
                            child: _buildSegmentedTabBar(
                              controller: _tabController2,
                              tabs: const ['AP', 'MGMT', 'Transport'],
                              width: screenWidth * 0.7,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.02),
                          Wrap(
                            alignment: WrapAlignment.spaceAround,
                            spacing: 20,
                            runSpacing: 10,
                            children: [
                              _buildGridItem(Icons.handshake, "Credit Vendor\nHOD"),
                              _buildGridItem(Icons.local_shipping, "Immediate"),
                              _buildGridItem(
                                  Icons.description, "Transport Memo\nAp Approval"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildCustomBottomNavigationBar(context),
    );
  }
}
