import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ink_and_wire/core/theme/app_colors.dart';
import 'package:ink_and_wire/features/chat/chat_services.dart';
import 'package:ink_and_wire/shared/widgets/custom_keyboard.dart';

class ChatScreen extends StatefulWidget {
  final String otherUid;
  final String otherName;

  const ChatScreen({
    super.key,
    required this.otherUid,
    required this.otherName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _chatService = ChatService();
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _currentUid = FirebaseAuth.instance.currentUser!.uid;

  void _send() async {
    if (_controller.text.trim().isEmpty) return;
    await _chatService.sendMessage(
      receiverId: widget.otherUid,
      text: _controller.text.trim(),
    );

    _controller.clear();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.bgBlack,
            boxShadow: [
              BoxShadow(
                color: AppColors.neonGreen.withOpacity(0.25),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
            border: Border(
              bottom: BorderSide(
                color: AppColors.neonGreen.withOpacity(0.4),
                width: 0.8,
              ),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: AppColors.neonGreen,
                    onPressed: () => Navigator.pop(context),
                  ),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.neonGreen,
                        width: 1.2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      color: AppColors.neonGreen,
                      size: 20,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.otherName,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.neonGreen,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'RobotoMono',
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'online', // later: realtime status
                          style: TextStyle(
                            color: AppColors.neonGreen.withOpacity(0.6),
                            fontSize: 12,
                            fontFamily: 'RobotoMono',
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.search),
                    color: AppColors.neonGreen,
                    onPressed: () {},
                  ),

                  IconButton(
                    icon: const Icon(Icons.more_vert),
                    color: AppColors.neonGreen,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          // MESSAGES
          Expanded(
            child: StreamBuilder(
              stream: _chatService.getMessages(widget.otherUid),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.neonGreen,
                    ),
                  );
                }

                final docs = snapshot.data!.docs;

                return ListView.builder(
                  controller: _scrollController,
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    final isMe = data['senderId'] == _currentUid;

                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 260),
                        margin: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 8,
                        ),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isMe
                              ? Colors.transparent
                              : AppColors.neonGreen,
                          border: Border.all(color: AppColors.neonGreen),
                        ),
                        child: Column(
                          crossAxisAlignment: isMe
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          children: [
                            Text(
                              data['text'],
                              style: TextStyle(
                                color: isMe
                                    ? AppColors.neonGreen
                                    : AppColors.bgBlack,
                                fontFamily: 'RobotoMono',
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '8:56am', // dummy timestamp
                              style: TextStyle(
                                fontSize: 10,
                                color: isMe
                                    ? AppColors.neonGreen
                                    : AppColors.bgBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          //INPUT BAR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              readOnly: true,
              showCursor: true,
              maxLines: null,
              cursorColor: AppColors.neonGreen,
              style: const TextStyle(
                color: AppColors.neonGreen,
                fontFamily: 'RobotoMono',
              ),
              decoration: InputDecoration(
                hintText: 'Enter Message',
                hintStyle: const TextStyle(color: AppColors.neonGreen),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.neonGreen),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.neonGreen),
                ),
                prefixIcon: const Icon(Icons.add, color: AppColors.neonGreen),
                suffixIcon: IconButton(
                  onPressed: _send,
                  icon: Icon(Icons.send),
                  color: AppColors.neonGreen,
                ),
              ),
            ),
          ),
          //CUSTOM KEYBOARD
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomKeyboard(controller: _controller, onEnter: _send),
          ),
        ],
      ),
    );
  }
}
