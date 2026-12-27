import 'package:flutter/material.dart';

void main() {
  runApp(const LostAndFoundApp());
}

class LostAndFoundApp extends StatelessWidget {
  const LostAndFoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Lost and Found',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const ItemListScreen(),
    );
  }
}

// Data model for one item
class Item {
  final String name;
  final String location;
  final String status; // "Lost" or "Found"
  final String date;
  final String description;
  final IconData icon;

  const Item({
    required this.name,
    required this.location,
    required this.status,
    required this.date,
    required this.description,
    required this.icon,
  });
}

// Sample data
const List<Item> items = [
  Item(name: 'Black Wallet', location: 'Cafeteria', status: 'Lost', date: '21 Dec 2026',
      description: 'Black leather wallet with a student card inside.', icon: Icons.account_balance_wallet),
  Item(name: 'Water Bottle', location: 'Library', status: 'Found', date: '22 Dec 2026',
      description: 'Blue steel bottle left on a reading table.', icon: Icons.local_drink),
  Item(name: 'Calculator', location: 'Room 204', status: 'Found', date: '22 Dec 2026',
      description: 'Scientific calculator with initials on the back.', icon: Icons.calculate),
  Item(name: 'USB Drive', location: 'Computer Lab', status: 'Lost', date: '23 Dec 2026',
      description: '32 GB red USB drive with a keyring.', icon: Icons.usb),
  Item(name: 'Umbrella', location: 'Main Gate', status: 'Found', date: '23 Dec 2026',
      description: 'Black folding umbrella.', icon: Icons.umbrella),
  Item(name: 'Headphones', location: 'Auditorium', status: 'Lost', date: '24 Dec 2026',
      description: 'White wireless headphones in a small case.', icon: Icons.headphones),
  Item(name: 'Bunch of Keys', location: 'Parking Area', status: 'Found', date: '24 Dec 2026',
      description: 'Three keys on a green keychain.', icon: Icons.key),
  Item(name: 'Notebook', location: 'Block B Corridor', status: 'Lost', date: '26 Dec 2026',
      description: 'Spiral notebook with software engineering notes.', icon: Icons.menu_book),
];

// Coloured label showing Lost or Found
class StatusLabel extends StatelessWidget {
  final String status;

  const StatusLabel({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = status == 'Lost' ? Colors.red.shade700 : Colors.green.shade700;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 12)),
    );
  }
}

// Screen 1: list of all items
class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Lost and Found')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(item.icon, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text(item.location),
                        const SizedBox(height: 6),
                        StatusLabel(status: item.status),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ItemDetailsScreen(item: item),
                        ),
                      );
                    },
                    child: const Text('View details'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Screen 2: details of the selected item
class ItemDetailsScreen extends StatelessWidget {
  final Item item;

  const ItemDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Item details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(item.icon, size: 100),
          const SizedBox(height: 16),
          Text(item.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Center(child: StatusLabel(status: item.status)),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.location_on),
            title: const Text('Location'),
            subtitle: Text(item.location),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Date reported'),
            subtitle: Text(item.date),
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Description'),
            subtitle: Text(item.description),
          ),
        ],
      ),
    );
  }
}
