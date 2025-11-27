import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/screens/settings_page.dart';
import 'package:myapp/src/screens/station_page.dart';
import 'package:myapp/src/widgets/summery_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _selectedIndex = 0;

  // Pages for bottom nav
  static const List<Widget> _pages = <Widget>[
    _HomeTab(),
    StationsPage(),
    Center(
      child: Text(
        "History",
        style: TextStyle(color: Colors.white, fontSize: 24),
      ),
    ),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Prevent device back button from closing app on Home
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0F19),
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFF0E1424),
          selectedItemColor: const Color(0xFF34D399),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.ev_station),
              label: 'Stations',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // TODO: Implement QR scan action
          },
          backgroundColor: const Color(0xFF34D399),
          child: const Icon(Icons.qr_code_scanner),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }
}

class _HomeTab extends ConsumerWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stationsAsync = ref.watch(stationsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to EVHub ⚡",
              style: TextStyle(
                fontSize: 26,
                color: Color(0xFF34D399),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Summary Cards
            Row(
              children: const [
                SummaryCard(
                  title: "Your EVs",
                  value: "2",
                  color: Color(0xFF22C55E),
                ),
                SizedBox(width: 12),
                SummaryCard(
                  title: "Active Booking",
                  value: "1",
                  color: Color(0xFF22C55E),
                ),
                SizedBox(width: 12),
                SummaryCard(
                  title: "Wallet",
                  value: "Rs 1200",
                  color: Color(0xFF22C55E),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              "Charging Stations",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),

            // Station List
            Expanded(
              child: stationsAsync.when(
                data: (stations) => ListView.builder(
                  itemCount: stations.length,
                  itemBuilder: (_, i) {
                    final s = stations[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0E1424),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        leading: const Icon(
                          Icons.ev_station,
                          size: 32,
                          color: Color(0xFF34D399),
                        ),
                        title: Text(
                          s.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          s.address,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: Colors.white,
                        ),
                        onTap: () => context.go('/station/${s.id}'),
                      ),
                    );
                  },
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => const Center(
                  child: Text(
                    'Failed to load',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
