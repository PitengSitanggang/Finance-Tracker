import 'package:finance_tracker/views/dashboard_screen.dart';
import 'package:flutter/material.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Daftar halaman sementara
  final List<Widget> _screens = [
    const DashboardScreen(),
    const Center(child: Text('Analytics Screen (Coming Soon)')),
    const Center(child: Text('Shopping Screen (Coming Soon)')),
    const Center(child: Text('Settings Screen (Coming Soon)')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: _screens[_selectedIndex],
      
      // Tombol Tengah Mengambang (FAB)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Memunculkan Bottom Sheet saat tombol + ditekan
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            builder: (context) => const Padding(
              padding: EdgeInsets.all(32.0),
              child: Text("Bottom Sheet Tambah Transaksi Muncul Di Sini!"),
            ),
          );
        },
        backgroundColor: const Color(0xFF1B5E20),
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      // Posisi FAB di tengah dock
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Navigasi Bawah
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.white,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_filled, 'Home', 0),
              _buildNavItem(Icons.bar_chart, 'Analytics', 1),
              const SizedBox(width: 48), // Ruang kosong untuk FAB di tengah
              _buildNavItem(Icons.shopping_bag_outlined, 'Shopping', 2),
              _buildNavItem(Icons.settings_outlined, 'Settings', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isActive = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF1B5E20) : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? const Color(0xFF1B5E20) : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}