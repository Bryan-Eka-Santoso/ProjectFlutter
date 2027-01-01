import 'package:flutter/material.dart';
import '../../l10n/app_language.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

/// Menggantikan DALAMPESANPANTI, DALAMPESANKOMUNITASDK, dan DALAMPESANKOMUNITASSBY.
class ChatDetailScreen extends StatefulWidget {
  final ChatThread thread;

  const ChatDetailScreen({super.key, required this.thread});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _inputController = TextEditingController();
  late final List<({String sender, String text, String time, bool isMe})>
      _messages;

  @override
  void initState() {
    super.initState();
    _messages = widget.thread.isCommunity
        ? [
            (
              sender: 'Nadira Alviana',
              text:
                  'Senang banget liat anak-anak panti menikmati makanannya hari ini!',
              time: '08.24',
              isMe: false,
            ),
            (
              sender: DummyData.userName,
              text: 'Alhamdulillah, semoga bulan depan kita bisa berkunjung lagi.',
              time: '08.25',
              isMe: true,
            ),
          ]
        : [
            (
              sender: DummyData.userName,
              text:
                  'Selamat pagi, mau bertanya apakah bisa berkunjung ke panti?',
              time: '06.45',
              isMe: true,
            ),
            (
              sender: widget.thread.title,
              text: 'Pagi, bisa kak. Rencananya di tanggal berapa ya?',
              time: '06.50',
              isMe: false,
            ),
          ];
  }

  void _send() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add((
        sender: DummyData.userName,
        text: text,
        time: 'Baru saja',
        isMe: true,
      ));
      _inputController.clear();
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.thread.title, style: const TextStyle(fontSize: 16)),
            Text(
              widget.thread.isCommunity ? context.tr('Grup Komunitas', 'Community Group') : 'Online',
              style: TextStyle(
                fontSize: 11,
                color: context.colors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment:
                      msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: msg.isMe ? AppTheme.deepBlue : context.colors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: msg.isMe
                          ? null
                          : Border.all(color: context.colors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!msg.isMe && widget.thread.isCommunity)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              msg.sender,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.deepBlue,
                              ),
                            ),
                          ),
                        Text(
                          msg.text,
                          style: TextStyle(
                            color: msg.isMe
                                ? Colors.white
                                : context.colors.textPrimary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg.time,
                          style: TextStyle(
                            fontSize: 10,
                            color: msg.isMe
                                ? Colors.white70
                                : context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              color: context.colors.surface,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      decoration: InputDecoration(
                        hintText: context.tr('Tulis pesan...', 'Write a message...'),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _send,
                    style: IconButton.styleFrom(
                      backgroundColor: AppTheme.deepBlue,
                    ),
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
