import 'package:flutter/material.dart';

class CustomTabBar extends StatefulWidget {
  @override
  _CustomTabBarState createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          // Container(
          //   margin: EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     color: Colors.grey[100],
          //     borderRadius: BorderRadius.circular(25),
          //   ),
          //   child: TabBar(
          //     controller: _tabController,
          //     indicator: BoxDecoration(
          //       color: Color(0xFF1E3A8A), // Dark blue color
          //       borderRadius: BorderRadius.circular(25),
          //     ),
          //     labelColor: Colors.white,
          //     unselectedLabelColor: Colors.grey[600],
          //     labelStyle: TextStyle(
          //       fontWeight: FontWeight.w600,
          //       fontSize: 16,
          //     ),
          //     unselectedLabelStyle: TextStyle(
          //       fontWeight: FontWeight.w500,
          //       fontSize: 16,
          //     ),
          //     indicatorSize: TabBarIndicatorSize.tab,
          //     dividerColor: Colors.transparent,
          //     tabs: [
          //       Tab(
          //         child: Container(
          //           height: 45,
          //           alignment: Alignment.center,
          //           child: Text('Recommended'),
          //         ),
          //       ),
          //       Tab(
          //         child: Container(
          //           height: 45,
          //           alignment: Alignment.center,
          //           child: Text('Favorites'),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),

          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(25),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: const Color(0xFF1E3A8A), // Dark blue color
                borderRadius: BorderRadius.circular(25),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey[600],
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,

              // 👇 এটাই hover/ripple effect remove করার জন্য
              overlayColor: MaterialStateProperty.all(Colors.transparent),

              tabs: const [
                Tab(
                  child: SizedBox(
                    height: 45,
                    child: Center(child: Text('Recommended')),
                  ),
                ),
                Tab(
                  child: SizedBox(
                    height: 45,
                    child: Center(child: Text('Favorites')),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Recommended Tab Content
                Recomand(),
                // Favorites Tab Content
                Favorites()
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Usage in your main app
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom TabBar Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CustomTabBar(),
      debugShowCheckedModeBanner: false,
    );
  }
}

void main() {
  runApp(MyApp());
}

class Recomand extends StatelessWidget {
  const Recomand({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.recommend,
            size: 80,
            color: Color(0xFF1E3A8A),
          ),
          SizedBox(height: 16),
          Text(
            'Recommended Content',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3A8A),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Here you can see recommended items',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}



class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.recommend,
            size: 80,
            color: Color(0xFF1E3A8A),
          ),
          SizedBox(height: 16),
          Text(
            'Recommended Content',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3A8A),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Here you can see recommended items',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

