import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      // We use a LayoutBuilder to decide which design to show
      home: const ResponsiveLayout(),
    );
  }
}

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // If the screen is wider than 900px, show the Web Design
        if (constraints.maxWidth > 900) {
          return const WebMainScreen();
        }
        // Otherwise, show your original ChatScreen (Mobile Design)
        return ChatScreen();
      },
    );
  }
}

class WebMainScreen extends StatelessWidget {
  const WebMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // 1. Web Sidebar (Only visible on web/desktop)
          Container(
            width: 300,
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Column(
              children: [
                const DrawerHeader(child: Center(child: Text("All Chats", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)))),
                Expanded(
                  child: ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) => ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text("Contact $index"),
                      subtitle: const Text("Last message preview..."),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          // 2. Your Important Detail: The actual ChatScreen
          Expanded(
            child: ChatScreen(),
          ),
        ],
      ),
    );
  }
}