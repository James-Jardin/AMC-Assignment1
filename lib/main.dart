import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(254, 8, 77, 55),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("My Flutter App"),

        // Hamburger menu
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),

        // Profile icon
        actions: const [
          IconButton(
            icon: Icon(Icons.person, color: Color.fromARGB(255, 250, 253, 255)),
            onPressed: null,
          ),
        ],
      ),

      // Navigation Drawer
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(254, 8, 77, 55)),
              child: Text(
                "AMC Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: const Center(
        child: Text(
          "Content Here!",
          style: TextStyle(
            color: Color.fromARGB(253, 171, 172, 171),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Chat Icon
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(254, 8, 77, 55),
        foregroundColor: Colors.white,
        child: const Icon(Icons.chat),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return const ChatModal();
            },
          );
        },
      ),
    );
  }
}

// Chat Modal
class ChatModal extends StatefulWidget {
  const ChatModal({super.key});

  @override
  State<ChatModal> createState() => _ChatModalState();
}

class _ChatModalState extends State<ChatModal> {
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 450,
        height: 550,
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // Chat Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Chat with us",
                  style: TextStyle(
                    color: Color.fromARGB(254, 8, 77, 55),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),

            const Divider(),

            // Empty Chat Area
            const Expanded(
              child: Center(
                child: Text(
                  "Is there anything I can help you with?",
                  style: TextStyle(
                    color: Color.fromARGB(254, 8, 77, 55),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                IconButton(
                  icon: const Icon(
                    Icons.send,
                    color: Color.fromARGB(254, 8, 77, 55),
                  ),
                  onPressed: () {
                    // Send button does nothing
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
