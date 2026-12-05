import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/screens/newsfeed_screen.dart';
import 'package:corpuz_comprog1/screens/notification_screen.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';
import 'package:corpuz_comprog1/widgets/newsfeed_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<String> _titles = const [
    appName,
    '$appName Notifications',
    'John Allen',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lpDeepIndigo,
      appBar: AppBar(
        backgroundColor: lpDarkPlum,
        shadowColor: lpWineBerry,
        elevation: 2,
        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: 24,
          color: lpWarmAmber,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.w700,
        ),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationScreen(),
          _ProfileTabPlaceholder(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: lpDarkPlum,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        selectedItemColor: lpWarmAmber,
        unselectedItemColor: lpSoftBlush.withValues(alpha: 0.65),
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}

class _ProfileTabPlaceholder extends StatefulWidget {
  const _ProfileTabPlaceholder();

  @override
  State<_ProfileTabPlaceholder> createState() => _ProfileTabPlaceholderState();
}

class _ProfileTabPlaceholderState extends State<_ProfileTabPlaceholder> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 150,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/john_allen_cover.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 16,
              bottom: -44,
              child: CircleAvatar(
                radius: 46,
                backgroundColor: lpDeepIndigo,
                child: const CircleAvatar(
                  radius: 42,
                  backgroundImage: AssetImage(
                    'assets/images/john_allen_profile.jpg',
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 52, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                text: 'John Allen',
                fontSize: 22,
                color: lpSoftBlush,
                fontWeight: FontWeight.bold,
                fontFamily: 'Klavika',
              ),
              const SizedBox(height: 4),
              CustomText(
                text: '@johnallen',
                fontSize: 14,
                color: lpWarmAmber,
                fontFamily: 'Frutiger',
              ),
              const SizedBox(height: 12),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ProfileStat(count: '248', label: 'Posts'),
                  _ProfileStat(count: '12.5K', label: 'Followers'),
                  _ProfileStat(count: '842', label: 'Following'),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: lpSoftBlush,
                        side: const BorderSide(color: lpWarmAmber),
                      ),
                      child: const Text('Follow'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: lpSoftBlush,
                        side: const BorderSide(color: lpRoseCrimson),
                      ),
                      child: const Text('Message'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              _ProfileTabButton(
                label: 'Posts',
                selected: _selectedTab == 0,
                onTap: () => setState(() => _selectedTab = 0),
              ),
              _ProfileTabButton(
                label: 'About',
                selected: _selectedTab == 1,
                onTap: () => setState(() => _selectedTab = 1),
              ),
              _ProfileTabButton(
                label: 'Photos',
                selected: _selectedTab == 2,
                onTap: () => setState(() => _selectedTab = 2),
              ),
            ],
          ),
        ),
        if (_selectedTab == 0)
          const NewsfeedCard(
            userName: 'John Allen',
            postContent: 'Sunset at the beach.',
            date: 'Today',
            numOfLikes: 248,
            avatarUrl: null,
            postImageUrl: 'https://picsum.photos/id/870/800/600',
          ),
        if (_selectedTab == 1)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: lpDarkPlum,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: CustomText(
                  text:
                      'John Allen is a student sharing memorable moments, photos, and updates with friends.',
                  fontSize: 14,
                  color: lpSoftBlush,
                  fontFamily: 'Frutiger',
                ),
              ),
            ),
          ),
        if (_selectedTab == 2)
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            padding: const EdgeInsets.all(12),
            children: const [
              _ProfilePhoto(url: 'https://picsum.photos/id/870/400/400'),
              _ProfilePhoto(
                url:
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
              ),
              _ProfilePhoto(
                url:
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
              ),
            ],
          ),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String count;
  final String label;

  const _ProfileStat({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: count,
          fontSize: 16,
          color: lpSoftBlush,
          fontWeight: FontWeight.bold,
          fontFamily: 'Frutiger',
        ),
        const SizedBox(height: 2),
        CustomText(
          text: label,
          fontSize: 12,
          color: lpWarmAmber,
          fontFamily: 'Frutiger',
        ),
      ],
    );
  }
}

class _ProfileTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ProfileTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? lpWarmAmber : lpWineBerry,
                width: selected ? 3 : 1,
              ),
            ),
          ),
          child: CustomText(
            text: label,
            fontSize: 13,
            color: selected ? lpWarmAmber : lpSoftBlush,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            fontFamily: 'Frutiger',
          ),
        ),
      ),
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  final String url;

  const _ProfilePhoto({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            const ColoredBox(color: lpWineBerry),
      ),
    );
  }
}
