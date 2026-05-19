import 'package:flutter/material.dart';
import 'chat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1014),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1014),

        title: const Text("WhatsApp", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),

        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt_outlined, color: Colors.white)),

          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert, color: Colors.white)),
        ],
      ),

      body: Column(
        children: [
          /// Search Bar
          Padding(
            padding: const EdgeInsets.all(16),

            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),

              decoration: BoxDecoration(color: const Color(0xff23282C), borderRadius: BorderRadius.circular(30)),

              child: const TextField(
                style: TextStyle(color: Colors.white),

                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search",

                  hintStyle: TextStyle(color: Colors.grey),

                  icon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),
          ),

          /// Chat List
          Expanded(
            child: ListView.builder(
              itemCount: 20,

              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(userName: "User $index")));
                  },

                  leading: CircleAvatar(backgroundColor: Colors.green.shade300, child: Text("${index + 1}")),

                  title: Text("User $index", style: const TextStyle(color: Colors.white)),

                  subtitle: const Text("Last message", style: TextStyle(color: Colors.grey)),

                  trailing: const Text("10:30 AM", style: TextStyle(color: Colors.grey)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
