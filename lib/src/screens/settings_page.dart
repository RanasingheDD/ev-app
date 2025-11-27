import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy user/EV/wallet data
    final userName = "Kasun Perera";
    final userEmail = "kasun@example.com";
    final userPhone = "+94 712345678";
    final evModel = "Tesla Model 3";
    final evBattery = "75 kWh";
    final walletBalance = 50.75;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E1424),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Color(0xFF34D399),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF34D399)),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Details
            const Text(
              'User Details',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF0E1424),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(
                  userName,
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userEmail, style: const TextStyle(color: Colors.grey)),
                    Text(userPhone, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // EV Details
            const Text(
              'EV Details',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF0E1424),
              child: ListTile(
                leading: const Icon(
                  Icons.ev_station,
                  color: Colors.greenAccent,
                ),
                title: Text(
                  evModel,
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  'Battery: $evBattery',
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Wallet Details
            const Text(
              'Wallet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF0E1424),
              child: ListTile(
                leading: const Icon(
                  Icons.account_balance_wallet,
                  color: Colors.greenAccent,
                ),
                title: Text(
                  'Balance: \$${walletBalance.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF34D399),
                  ),
                  onPressed: () {
                    // Navigate to add funds page
                  },
                  child: const Text(
                    'Add Funds',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // App Settings
            const Text(
              'App Settings',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: const Color(0xFF0E1424),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text(
                      'Enable Notifications',
                      style: TextStyle(color: Colors.white),
                    ),
                    value: true,
                    onChanged: (val) {},
                  ),
                  ListTile(
                    title: const Text(
                      'Language',
                      style: TextStyle(color: Colors.white),
                    ),
                    subtitle: const Text(
                      'English',
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                    ),
                    onTap: () {},
                  ),
                  ListTile(
                    title: const Text(
                      'Dark Mode',
                      style: TextStyle(color: Colors.white),
                    ),
                    trailing: Switch(
                      value: true,
                      onChanged: (val) {},
                      activeColor: const Color(0xFF34D399),
                    ),
                  ),
                  ListTile(
                    title: const Text(
                      'Change Password',
                      style: TextStyle(color: Colors.white),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                    ),
                    onTap: () {},
                  ),
                  ListTile(
                    title: const Text(
                      'Logout',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    onTap: () {},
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
