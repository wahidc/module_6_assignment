import 'package:flutter/material.dart';

void main() {
  runApp(const ContactListApp());
}

class ContactListApp extends StatelessWidget {
  const ContactListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ContactListScreen(),
      theme: ThemeData(
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF607D8B)),
      ),
    );
  }
}

class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  final List<Map<String, String>> contacts = const [
    {'name': 'Jawad', 'phone': '01877777777'},
    {'name': 'Ferdous', 'phone': '01673777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
    {'name': 'Hasan', 'phone': '01745-777777'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: const Text(
          'Contact List',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF607D8B),
      ),

      // Body
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Name TextFormField
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Hasan',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Phone TextFromBuild
            TextFormField(
              decoration: InputDecoration(
                hintText: '01745-777777',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Add Button
            SizedBox(
              width: double.infinity,
              height: 34,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF607D8B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text('Add'),
              ),
            ),

            const SizedBox(height: 25),

            // Contact List
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];

                  return Card(
                    elevation: 0,
                    color: const Color(0xFFF5F5F5),
                    margin: EdgeInsets.only(bottom: 6),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),

                      // Person Icon
                      leading: const Icon(
                        Icons.person,
                        size: 34,
                        color: Color.fromARGB(255, 95, 9, 2),
                      ),

                      // Name and Phone
                      title: Text(
                        contact['name']!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                        ),
                      ),

                      subtitle: Text(
                        contact['phone']!,
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),

                      // Phone ICon
                      trailing: Icon(Icons.phone, color: Colors.blue, size: 25),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
