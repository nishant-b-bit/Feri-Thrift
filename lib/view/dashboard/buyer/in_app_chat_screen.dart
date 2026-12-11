
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'chat_media_service.dart';

const Color _chatGreen = Color(0xFF063D2D);
const Color _chatBackground = Color(0xFFF8F9F2);
const Color _chatBorder = Color(0xFFECEDE6);

class InAppChatScreen extends StatefulWidget {
  const InAppChatScreen({super.key});

  @override
  State<InAppChatScreen> createState() => _InAppChatScreenState();
}

class _InAppChatScreenState extends State<InAppChatScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> conversations = [
    {
      'name': 'Aarav Vintage',
      'username': '@aarav_vintage',
      'initials': 'AV',
      'lastMessage': 'I can share more pictures if you need.',
      'time': '2:45 PM',
      'unread': 2,
      'online': true,
      'product': 'Carhartt Canvas Jacket',
      'price': 'NPR 3,800',
    },
    {
      'name': 'Maya Threads',
      'username': '@maya_threads',
      'initials': 'MT',
      'lastMessage': 'Thank you for your purchase!',
      'time': 'Yesterday',
      'unread': 0,
      'online': false,
      'product': '90s Knitted Wool Sweater',
      'price': 'NPR 1,950',
    },
    {
      'name': 'Pokhara Thrift',
      'username': '@pokhara_thrift',
      'initials': 'PT',
      'lastMessage': 'Yes, the item is still available.',
      'time': 'Mon',
      'unread': 0,
      'online': true,
      'product': 'Corduroy Sherpa Jacket',
      'price': 'NPR 2,400',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredConversations = conversations.where((chat) {
      final query = searchController.text.toLowerCase();

      return chat['name'].toString().toLowerCase().contains(query) ||
          chat['product'].toString().toLowerCase().contains(query) ||
          chat['username'].toString().toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: _chatBackground,
      body: SafeArea(
        child: Column(
          children: [
            _header(context),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                children: [
                  Row(
                    children: [
                      const Text(
                        'Messages',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECEBD9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${conversations.length} chats',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'A little conversation goes a long way.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _chatBorder),
                    ),
                    child: TextField(
                      controller: searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        icon: Icon(
                          Icons.search,
                          color: Colors.black45,
                        ),
                        hintText: 'Search conversations',
                        hintStyle: TextStyle(fontSize: 13),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'YOUR CONVERSATIONS',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black45,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (filteredConversations.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 30),
                      child: Center(
                        child: Text(
                          'No conversations found.',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ),
                    )
                  else
                    ...filteredConversations.map(_conversationTile),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EEE5),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          color: _chatGreen,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Stay safe on Feri. Keep your conversations and payments within the app.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: _chatGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 8),
      child: Row(
        children: [
          const Text(
            'Feri',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _chatGreen,
            ),
          ),

          const SizedBox(width: 10),
          const Text('•'),
          const SizedBox(width: 10),

          const Text(
            'Inbox',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new notifications'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),

          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE5E8DB),
            child: Icon(
              Icons.person_outline,
              color: _chatGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _conversationTile(Map<String, dynamic> chat) {
    return InkWell(
      onTap: () {
        setState(() => chat['unread'] = 0);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatConversationScreen(
              conversation: chat,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _chatBorder),
        ),
        child: Row(
          children: [
            _avatar(
              chat['initials'],
              online: chat['online'],
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat['name'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    chat['lastMessage'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    chat['product'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: _chatGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['time'],
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.black45,
                  ),
                ),

                const SizedBox(height: 9),

                if (chat['unread'] > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: _chatGreen,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${chat['unread']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                else
                  const Icon(
                    Icons.chevron_right,
                    color: Colors.black38,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


class ChatConversationScreen extends StatefulWidget {
  final Map<String, dynamic> conversation;

  const ChatConversationScreen({
    super.key,
    required this.conversation,
  });

  @override
  State<ChatConversationScreen> createState() =>
      _ChatConversationScreenState();
}

class _ChatConversationScreenState
    extends State<ChatConversationScreen> {
  final TextEditingController messageController =
  TextEditingController();

  final ScrollController scrollController = ScrollController();

  // Media sharing service
  final ChatMediaService _mediaService = ChatMediaService();

  late final List<Map<String, dynamic>> messages;

  @override
  void initState() {
    super.initState();

    messages = [
      {
        'text': 'Hi! I am interested in this item. Is it still available?',
        'mine': true,
        'time': '2:20 PM',
      },
      {
        'text': 'Hello! Yes, it is still available.',
        'mine': false,
        'time': '2:25 PM',
      },
      {
        'text': 'Could you share a few more details about its condition?',
        'mine': true,
        'time': '2:30 PM',
      },
      {
        'text': 'Of course! It is in great condition. I can share more pictures if you need.',
        'mine': false,
        'time': '2:45 PM',
      },
    ];
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'type': 'text',
        'text': text,
        'mine': true,
        'time': TimeOfDay.now().format(context),
      });
    });

    messageController.clear();

    _scrollToBottom();
  }

  // --------------------------------------------------
  // SCROLL TO LATEST MESSAGE
  // --------------------------------------------------

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // --------------------------------------------------
  // SHOW ATTACHMENT OPTIONS
  // --------------------------------------------------

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _chatBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Share Media',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _attachmentOption(
                    icon: Icons.photo_library_outlined,
                    title: 'Gallery',
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _pickImage(false);
                    },
                  ),

                  _attachmentOption(
                    icon: Icons.camera_alt_outlined,
                    title: 'Camera',
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _pickImage(true);
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // --------------------------------------------------
  // ATTACHMENT OPTION DESIGN
  // --------------------------------------------------

  Widget _attachmentOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: SizedBox(
        width: 110,
        child: Column(
          children: [
            Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EEE5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: _chatGreen,
                size: 28,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // PICK IMAGE FROM GALLERY OR CAMERA
  // --------------------------------------------------

  Future<void> _pickImage(bool fromCamera) async {
    try {
      final XFile? image = fromCamera
          ? await _mediaService.takePhoto()
          : await _mediaService.pickImage();

      if (image == null || !mounted) return;

      _showImagePreview(image);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to select image: $e'),
        ),
      );
    }
  }

  // --------------------------------------------------
  // IMAGE PREVIEW BEFORE SENDING
  // --------------------------------------------------

  void _showImagePreview(XFile image) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Preview Image',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.file(
                    File(image.path),
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                        },
                        child: const Text('Cancel'),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _chatGreen,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          _sendImageMessage(image);
                        },
                        child: const Text('Send Image'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --------------------------------------------------
  // SEND IMAGE MESSAGE
  // --------------------------------------------------

  void _sendImageMessage(XFile image) {
    setState(() {
      messages.add({
        'type': 'image',
        'imagePath': image.path,
        'text': '',
        'mine': true,
        'time': TimeOfDay.now().format(context),
      });
    });

    _scrollToBottom();
  }

  // --------------------------------------------------
  // CHAT SCREEN UI
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final chat = widget.conversation;

    return Scaffold(
      backgroundColor: _chatBackground,
      appBar: AppBar(
        backgroundColor: _chatBackground,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: _chatGreen,
          ),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            _avatar(
              chat['initials'],
              online: chat['online'],
              radius: 18,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat['name'],
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    chat['online'] ? 'Online' : 'Last seen recently',
                    style: const TextStyle(
                      color: Colors.black45,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _showChatInfo(context, chat),
            icon: const Icon(
              Icons.more_vert,
              color: _chatGreen,
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          _productPreview(chat),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: const Text(
              'TODAY',
              style: TextStyle(
                fontSize: 10,
                color: Colors.black45,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _messageBubble(messages[index]);
              },
            ),
          ),

          _messageInput(),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // PRODUCT PREVIEW
  // --------------------------------------------------

  Widget _productPreview(Map<String, dynamic> chat) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _chatBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFFE9E8DE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.checkroom_outlined,
              color: _chatGreen,
            ),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DISCUSSING ITEM',
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.black45,
                    fontWeight: FontWeight.bold,
                    letterSpacing: .6,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  chat['product'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  chat['price'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: _chatGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 13,
            color: Colors.black38,
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // MESSAGE BUBBLE (TEXT + IMAGE)
  // --------------------------------------------------

  Widget _messageBubble(Map<String, dynamic> message) {
    final bool mine = message['mine'] == true;
    final bool isImage = message['type'] == 'image';

    return Align(
      alignment: mine
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * .76,
        ),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: mine ? _chatGreen : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(mine ? 16 : 4),
            bottomRight: Radius.circular(mine ? 4 : 16),
          ),
          border: mine ? null : Border.all(color: _chatBorder),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (isImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: Image.file(
                  File(message['imagePath']),
                  width: 220,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 220,
                      height: 200,
                      color: Colors.black12,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image_outlined,
                        size: 35,
                        color: Colors.black45,
                      ),
                    );
                  },
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.fromLTRB(5, 3, 5, 0),
                child: Text(
                  message['text'] ?? '',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    color: mine ? Colors.white : Colors.black87,
                  ),
                ),
              ),

            const SizedBox(height: 5),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                message['time'],
                style: TextStyle(
                  fontSize: 9,
                  color: mine ? Colors.white70 : Colors.black38,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // MESSAGE INPUT
  // --------------------------------------------------

  Widget _messageInput() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        12,
        10,
        12,
        MediaQuery.of(context).viewInsets.bottom > 0 ? 10 : 14,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: _chatBorder),
        ),
      ),

      child: Row(
        children: [
          // Attachment button
          IconButton(
            onPressed: _showAttachmentOptions,
            icon: const Icon(
              Icons.add_circle_outline,
              color: _chatGreen,
            ),
          ),

          Expanded(
            child: TextField(
              controller: messageController,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Write a message...',
                hintStyle: const TextStyle(fontSize: 12),
                filled: true,
                fillColor: _chatBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 11,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),

          const SizedBox(width: 8),

          CircleAvatar(
            radius: 22,
            backgroundColor: _chatGreen,
            child: IconButton(
              onPressed: _sendMessage,
              icon: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // CHAT INFORMATION
  // --------------------------------------------------

  void _showChatInfo(
      BuildContext context,
      Map<String, dynamic> chat,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: _chatBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _avatar(
              chat['initials'],
              online: chat['online'],
              radius: 30,
            ),

            const SizedBox(height: 12),

            Text(
              chat['name'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              chat['username'],
              style: const TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 18),

            const ListTile(
              leading: Icon(
                Icons.shield_outlined,
                color: _chatGreen,
              ),
              title: Text('Keep transactions on Feri'),
              subtitle: Text(
                'Never share your password or verification codes.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// REUSABLE AVATAR
// --------------------------------------------------

Widget _avatar(
    String initials, {
      required bool online,
      double radius = 25,
    }) {
  return Stack(
    children: [
      CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE5E8DB),
        child: Text(
          initials,
          style: const TextStyle(
            color: _chatGreen,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),

      if (online)
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            width: 11,
            height: 11,
            decoration: BoxDecoration(
              color: const Color(0xFF39A66B),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
          ),
        ),
    ],
  );
}
