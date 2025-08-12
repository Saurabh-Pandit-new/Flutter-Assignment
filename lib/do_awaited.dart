import 'package:flutter/material.dart';

class DoAwaited extends StatefulWidget {
  const DoAwaited({Key? key}) : super(key: key);

  @override
  State<DoAwaited> createState() => _DoAwaitedState();
}

class _DoAwaitedState extends State<DoAwaited> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _bottomNavIndex = 0;

  final Color _blue = const Color(0xFF4B7D91);
  final Color _lightBlue = const Color(0xFF729CB0);
  final Color _pendingBgColor = const Color(0xFF729CB0);
  final Color _deliveredBgColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  double scaleWidth(BuildContext context, double size) {
    final screenWidth = MediaQuery.of(context).size.width;
    return size * (screenWidth / 400);
  }

  double scaleHeight(BuildContext context, double size) {
    final screenHeight = MediaQuery.of(context).size.height;
    return size * (screenHeight / 800);
  }

  Widget _buildCard(BuildContext context, {required bool isPending}) {
    final bgColor = isPending ? _pendingBgColor : _deliveredBgColor;
    final textColor = isPending ? Colors.white : _blue;
    final borderRadius = BorderRadius.circular(scaleWidth(context, 16));

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: scaleWidth(context, 16),
        vertical: scaleHeight(context, 8),
      ),
      padding: EdgeInsets.all(scaleWidth(context, 16)),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: borderRadius,
        border: isPending ? null : Border.all(color: _blue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'CB00439/LAI/24-25',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: scaleWidth(context, 18),
                    color: textColor,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isPending ? _blue : _lightBlue,
                ),
                padding: EdgeInsets.all(scaleWidth(context, 8)),
                child: Icon(
                  Icons.open_in_new,
                  color: Colors.white,
                  size: scaleWidth(context, 20),
                ),
              )
            ],
          ),
          SizedBox(height: scaleHeight(context, 16)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn(
                  context, 'Consignee', 'Griffith Foods\nPrivate Limited', textColor),
              _infoColumn(context, 'Port', 'Chennai Sea', textColor),
              _infoColumn(context, 'Mode', 'Air', textColor),
            ],
          ),
          SizedBox(height: scaleHeight(context, 16)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn(context, 'ETA', '19/11/2023', textColor),
              _infoColumn(context, 'ATA', '20/09/2024', textColor),
              _infoColumn(context, 'HBL/HAWB No', '78844522874', textColor),
            ],
          ),
          SizedBox(height: scaleHeight(context, 16)),
          Divider(color: isPending ? Colors.white54 : _blue),
          SizedBox(height: scaleHeight(context, 8)),
          Center(
            child: Text(
              isPending ? 'Pending' : 'Delivered',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: scaleWidth(context, 14),
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(BuildContext context, String label, String value, Color color) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: scaleWidth(context, 14),
              color: color,
            ),
          ),
          SizedBox(height: scaleHeight(context, 4)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: scaleWidth(context, 13),
              height: 1.3,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildCustomBottomNavItem(
      IconData icon, String label, int index) {
    final bool isSelected = _bottomNavIndex == index;


    return BottomNavigationBarItem(
      icon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Icon(
                icon,
                color: isSelected ? _lightBlue : const Color(0xFF9BA8BA),
              ),
              if (isSelected)
                Positioned(
                  bottom: -6,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _lightBlue,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          if (isSelected)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                label,
                style: TextStyle(
                  color: _lightBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      label: '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: scaleWidth(context, 28)),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'Do Awaited',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: scaleWidth(context, 28),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black, size: scaleWidth(context, 30)),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.add, color: Colors.black, size: scaleWidth(context, 30)),
            onPressed: () {},
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) => setState(() => _bottomNavIndex = index),
        backgroundColor: const Color(0xFFF8F6FF),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          _buildCustomBottomNavItem(Icons.home, 'Home', 0),
          _buildCustomBottomNavItem(Icons.account_balance_wallet_outlined, 'Wallet', 1),
          _buildCustomBottomNavItem(Icons.pie_chart_outline, 'Stats', 2),
          _buildCustomBottomNavItem(Icons.person_outline, 'Profile', 3),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: scaleWidth(context, 2),
                  vertical: scaleHeight(context, 16)),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          indicator: BoxDecoration(),
                          labelPadding:
                          EdgeInsets.symmetric(horizontal: scaleWidth(context, 6)),
                          padding: EdgeInsets.zero,
                          labelColor: Colors.white,
                          labelStyle: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: scaleWidth(context, 16)),
                          unselectedLabelStyle: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: scaleWidth(context, 14)),
                          tabs: List.generate(3, (index) {
                            final titles = [' All ', 'Pending', 'Delivered'];
                            final isSelected = _tabController.index == index;
                            return Tab(
                              child: Container(
                                margin: EdgeInsets.only(right: scaleWidth(context, 4)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: scaleWidth(context, 12),
                                    vertical: scaleHeight(context, 8)),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected ? _blue : Colors.white,
                                  borderRadius: BorderRadius.circular(scaleWidth(context, 40)),
                                  border: Border.all(
                                    color: isSelected ? _blue : Colors.grey,
                                    width: 2,
                                  ),
                                ),
                                child: Text(
                                  titles[index],
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.grey,
                                    fontSize: scaleWidth(context, 16),
                                    fontWeight:
                                    isSelected ? FontWeight.w800 : FontWeight.w600,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  ListView(
                    children: [
                      _buildCard(context, isPending: true),
                      _buildCard(context, isPending: false),
                      _buildCard(context, isPending: true),
                    ],
                  ),
                  ListView(
                    children: [
                      _buildCard(context, isPending: true),
                    ],
                  ),
                  ListView(
                    children: [
                      _buildCard(context, isPending: false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
