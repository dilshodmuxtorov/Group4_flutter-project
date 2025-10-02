//Group 4

// Muxtorov Dilshod (IT guy)
// Sayidabdullaxon Baxodirov 
// Hayitov Faxriddin
// Azizbek Abdurashidov
// Azamat Eshquziyev
// Durdana Yembbergenova
// Marjona Sodiqova
// Malika Hasanboyeva
// Madina Bahriddinova
// Jamol Shoymurzayev
// Kamronbek Olimov
// Mirzohid Abdurazzoqov
// Muxtorov Abdulaziz
// Axmat Xurshetov
// Odiljon Olimjonov

import 'package:flutter/material.dart';

void main() {
  runApp(const RoutesDemoApp());
}

class RoutesDemoApp extends StatelessWidget {
  const RoutesDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routes Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const RoutePickerPage(),
        '/first': (context) => const TopTabsPage(),
        '/second': (context) => const BottomNavigationPage(),
      },
    );
  }
}

class RoutePickerPage extends StatelessWidget {
  const RoutePickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Picker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/first'),
              child: const Text('Open Tab Bar'),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/second'),
              child: const Text('Open Bottom Navigation'),
            ),
          ],
        ),
      ),
    );
  }
}

class TopTabsPage extends StatelessWidget {
  const TopTabsPage({super.key});

  static const _tabs = [
    Tab(text: 'Home', icon: Icon(Icons.home_outlined)),
    Tab(text: 'Search', icon: Icon(Icons.search_outlined)),
    Tab(text: 'Feed', icon: Icon(Icons.rss_feed_outlined)),
    Tab(text: 'Alerts', icon: Icon(Icons.notifications_outlined)),
    Tab(text: 'Profile', icon: Icon(Icons.person_outline)),
  ];

  static const _pages = [
    _TabContent(title: 'Home', message: 'Welcome to the first route.'),
    _TabContent(title: 'Search', message: 'Swipe or tap to explore more.'),
    _TabContent(title: 'Feed', message: 'Keep up with the latest updates.'),
    _TabContent(title: 'Alerts', message: 'Notifications appear here.'),
    _TabContent(title: 'Profile', message: 'Customize your profile settings.'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Top Tabs'),
          bottom: const TabBar(tabs: _tabs, isScrollable: true),
        ),
        body: const TabBarView(children: _pages),
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.auto_awesome,
            size: 96,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

class BottomNavigationPage extends StatefulWidget {
  const BottomNavigationPage({super.key});

  @override
  State<BottomNavigationPage> createState() => _BottomNavigationPageState();
}

class _BottomNavigationPageState extends State<BottomNavigationPage> {
  int _currentIndex = 0;

  static const _items = [
    BottomNavigationBarItem(
        icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
    BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: 'Map'),
    BottomNavigationBarItem(
        icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
    BottomNavigationBarItem(
        icon: Icon(Icons.settings_outlined), label: 'Settings'),
    BottomNavigationBarItem(icon: Icon(Icons.help_outline), label: 'Help'),
  ];

  static final _pages = [
    _BottomContent(
        title: 'Dashboard',
        description: 'Overview of your activity on the second route.'),
    _BottomContent(
        title: 'Map', description: 'Find locations and navigate with ease.'),
    _BottomContent(
        title: 'Chat', description: 'Stay in touch with your contacts.'),
    _BottomContent(
        title: 'Settings', description: 'Adjust preferences and app options.'),
    _BottomContent(title: 'Help', description: 'Get assistance and read FAQs.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Navigation'),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        items: _items,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _BottomContent extends StatelessWidget {
  const _BottomContent({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey(title),
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
