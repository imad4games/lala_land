import 'package:flutter/material.dart';
import '../models/attraction.dart';

class VisitorPortal extends StatefulWidget {
  final String userName;
  const VisitorPortal({super.key, this.userName = 'زائر'});

  @override
  State<VisitorPortal> createState() => _VisitorPortalState();
}

class _VisitorPortalState extends State<VisitorPortal> {
  int _selectedTab = 0;

  void _buyTicket(Attraction attraction) {
    if (!attraction.isOpen) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('⚠️ هذه اللعبة مغلقة حالياً')),
      );
      return;
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎫 تم شراء تذكرة ${attraction.name} بنجاح!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بوابة الزوار'),
        backgroundColor: const Color(0xFF6C63FF),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.person, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  widget.userName,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _selectedTab == 0
          ? _buildGamesTab()
          : _selectedTab == 1
              ? _buildGiftsTab()
              : _buildMediaTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6C63FF),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.sports_esports),