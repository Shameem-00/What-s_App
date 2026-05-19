import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'message_model.dart';

class ChatScreen extends StatefulWidget {
  final String userName;

  const ChatScreen({super.key, required this.userName});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  final List<MessageModel> messages = [
    MessageModel(text: "Hello 👋", isMe: false, time: "10:20 AM"),

    MessageModel(text: "Hi Bro", isMe: true, time: "10:21 AM"),
  ];

  void sendMessage() {
    if (controller.text.trim().isEmpty) {
      return;
    }

    messages.add(MessageModel(text: controller.text, isMe: true, time: "Now"));

    controller.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1014),

      appBar: AppBar(
        backgroundColor: const Color(0xFF202C33),

        title: Row(
          children: [
            const CircleAvatar(),

            const SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(widget.userName, style: const TextStyle(color: Colors.white)),

                const Text("online", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),

        actions: const [Icon(Icons.videocam, color: Colors.white), SizedBox(width: 18), Icon(Icons.call, color: Colors.white), SizedBox(width: 18)],
      ),

      body: Column(
        children: [
          /// Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),

              itemCount: messages.length,

              itemBuilder: (context, index) {
                final message = messages[index];

                return Align(
                  alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),

                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

                    decoration: BoxDecoration(
                      color: message.isMe ? const Color(0xFF005C4B) : const Color(0xFF202C33),

                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: [
                        Text(message.text, style: const TextStyle(color: Colors.white)),

                        const SizedBox(height: 4),

                        Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Text(message.time, style: const TextStyle(color: Colors.grey, fontSize: 11)),

                            if (message.isMe)
                              const Padding(padding: EdgeInsets.only(left: 4), child: Icon(Icons.done_all, size: 16, color: Colors.blue)),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          /// Input
          Container(
            padding: const EdgeInsets.all(10),

            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      filled: true,

                      fillColor: const Color(0xFF202C33),

                      hintText: "Message",

                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                      prefixIcon: const Icon(Icons.emoji_emotions_outlined, color: Colors.grey),

                      /// Camera + Attachment Icon
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          /// Link / Attachment
                          IconButton(onPressed: () {}, icon: const Icon(Icons.attach_file, color: Colors.grey)),

                          /// Camera
                          IconButton(onPressed: () {}, icon: const Icon(Icons.currency_rupee_sharp, color: Colors.grey)),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt, color: Colors.grey)),
                        ],
                      ),

                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                    ),
                  ),
                ),

                Gap(10),

                GestureDetector(
                  onTap: sendMessage,

                  child: const CircleAvatar(backgroundColor: Color(0xFF21C063), child: Icon(Icons.send, color: Colors.white,size: 20,)),
                ),
              ],
            ),
          ),
          Gap(14)
        ],
      ),
    );
  }
}
