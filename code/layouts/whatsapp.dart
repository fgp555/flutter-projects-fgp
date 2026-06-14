import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppCloneApp());
}

// ─── Tema y colores ──────────────────────────────────────────────────────────
class WAColors {
  static const background = Color(0xFF111B21);
  static const surface = Color(0xFF1F2C34);
  static const surfaceVariant = Color(0xFF2A3942);
  static const primary = Color(0xFF00A884);
  static const primaryLight = Color(0xFF00CF9D);
  static const onPrimary = Colors.white;
  static const textPrimary = Color(0xFFE9EDEF);
  static const textSecondary = Color(0xFF8696A0);
  static const divider = Color(0xFF2A3942);
  static const bubble = Color(0xFF005C4B);
  static const bubbleIn = Color(0xFF1F2C34);
  static const unread = Color(0xFF00A884);
  static const icon = Color(0xFFAEBBC5);
}

// ─── Modelos de datos ────────────────────────────────────────────────────────
class ChatItem {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final String avatarText;
  final Color avatarColor;
  final bool isOnline;
  final bool isSent;
  final bool isRead;

  const ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    required this.avatarText,
    required this.avatarColor,
    this.isOnline = false,
    this.isSent = false,
    this.isRead = false,
  });
}

class Message {
  final String text;
  final String time;
  final bool isMe;
  final bool isRead;

  const Message({
    required this.text,
    required this.time,
    required this.isMe,
    this.isRead = false,
  });
}

class StatusItem {
  final String name;
  final String avatarText;
  final Color avatarColor;
  final bool isMine;

  const StatusItem({
    required this.name,
    required this.avatarText,
    required this.avatarColor,
    this.isMine = false,
  });
}

// ─── Datos de ejemplo ────────────────────────────────────────────────────────
final chats = [
  const ChatItem(
    name: 'María González',
    lastMessage: '¿A qué hora es la reunión mañana?',
    time: '12:45',
    unreadCount: 3,
    avatarText: 'MG',
    avatarColor: Color(0xFF6B4FBB),
    isOnline: true,
  ),
  const ChatItem(
    name: 'Familia 🏠',
    lastMessage: 'Carlos: Ya llegué, todo bien',
    time: '11:30',
    unreadCount: 8,
    avatarText: 'F',
    avatarColor: Color(0xFFD4526E),
  ),
  const ChatItem(
    name: 'Juan Pérez',
    lastMessage: '👍',
    time: '10:15',
    avatarText: 'JP',
    avatarColor: Color(0xFF2196F3),
    isOnline: true,
    isSent: true,
    isRead: true,
  ),
  const ChatItem(
    name: 'Trabajo Dev 💻',
    lastMessage: 'Tú: El PR ya está listo para review',
    time: 'Ayer',
    avatarText: 'TD',
    avatarColor: Color(0xFF00A884),
    isSent: true,
    isRead: true,
  ),
  const ChatItem(
    name: 'Ana Rodríguez',
    lastMessage: 'Perfecto, nos vemos entonces',
    time: 'Ayer',
    avatarText: 'AR',
    avatarColor: Color(0xFFFF7043),
  ),
  const ChatItem(
    name: 'Pedro Martínez',
    lastMessage: 'Gracias por el dato 🙏',
    time: 'Lun',
    avatarText: 'PM',
    avatarColor: Color(0xFF26A69A),
  ),
  const ChatItem(
    name: 'Amigos del gym 🏋️',
    lastMessage: 'Sofía: ¿Alguien va mañana a las 7?',
    time: 'Dom',
    unreadCount: 1,
    avatarText: 'AG',
    avatarColor: Color(0xFFF57F17),
  ),
  const ChatItem(
    name: 'Laura Sánchez',
    lastMessage: 'Te mando el archivo ahora',
    time: 'Sáb',
    avatarText: 'LS',
    avatarColor: Color(0xFFAB47BC),
  ),
];

final messages = [
  const Message(text: '¿Hola! ¿Cómo estás?', time: '10:00', isMe: false),
  const Message(
    text: '¡Muy bien, gracias! ¿Y tú?',
    time: '10:01',
    isMe: true,
    isRead: true,
  ),
  const Message(
    text: 'Todo perfecto. Oye, ¿a qué hora es la reunión mañana?',
    time: '10:05',
    isMe: false,
  ),
  const Message(
    text: 'A las 10am, en la sala de conferencias del piso 3',
    time: '10:06',
    isMe: true,
    isRead: true,
  ),
  const Message(
    text: 'Perfecto, ahí estaré. ¿Traigo algo?',
    time: '10:07',
    isMe: false,
  ),
  const Message(
    text: 'Solo trae el reporte que te envié ayer',
    time: '10:08',
    isMe: true,
    isRead: true,
  ),
  const Message(
    text: 'Ah sí, ya lo revisé. Tengo algunas preguntas al respecto',
    time: '10:10',
    isMe: false,
  ),
  const Message(
    text: 'Claro, podemos hablar de eso en la reunión 👍',
    time: '10:11',
    isMe: true,
    isRead: false,
  ),
  const Message(
    text: '¿A qué hora es la reunión mañana?',
    time: '12:45',
    isMe: false,
  ),
];

final statuses = [
  const StatusItem(
    name: 'Mi estado',
    avatarText: 'YO',
    avatarColor: Color(0xFF00A884),
    isMine: true,
  ),
  const StatusItem(
    name: 'María González',
    avatarText: 'MG',
    avatarColor: Color(0xFF6B4FBB),
  ),
  const StatusItem(
    name: 'Juan Pérez',
    avatarText: 'JP',
    avatarColor: Color(0xFF2196F3),
  ),
  const StatusItem(
    name: 'Ana Rodríguez',
    avatarText: 'AR',
    avatarColor: Color(0xFFFF7043),
  ),
  const StatusItem(
    name: 'Pedro Martínez',
    avatarText: 'PM',
    avatarColor: Color(0xFF26A69A),
  ),
];

// ─── App principal ───────────────────────────────────────────────────────────
class WhatsAppCloneApp extends StatelessWidget {
  const WhatsAppCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: WAColors.primary,
          surface: WAColors.surface,
        ),
        scaffoldBackgroundColor: WAColors.background,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ─── Pantalla principal con navegación ───────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WAColors.background,
      appBar: AppBar(
        backgroundColor: WAColors.surface,
        elevation: 0,
        titleSpacing: 16,
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            color: WAColors.primary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: WAColors.icon),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: WAColors.icon),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: WAColors.icon),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: WAColors.primary,
          indicatorWeight: 3,
          labelColor: WAColors.primary,
          unselectedLabelColor: WAColors.textSecondary,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          tabs: const [
            Tab(icon: Icon(Icons.group, size: 20)),
            Tab(text: 'CHATS'),
            Tab(text: 'ESTADO'),
            Tab(text: 'LLAMADAS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [CommunitiesTab(), ChatsTab(), StatusTab(), CallsTab()],
      ),
    );
  }
}

// ─── TAB: Chats ──────────────────────────────────────────────────────────────
class ChatsTab extends StatelessWidget {
  const ChatsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index];
            return ChatListTile(chat: chat);
          },
        ),
        Positioned(
          bottom: 20,
          right: 16,
          child: FloatingActionButton(
            backgroundColor: WAColors.primary,
            onPressed: () {},
            child: const Icon(Icons.chat, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class ChatListTile extends StatelessWidget {
  final ChatItem chat;
  const ChatListTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatScreen(chat: chat)),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                WAAvatar(
                  text: chat.avatarText,
                  color: chat.avatarColor,
                  size: 52,
                ),
                if (chat.isOnline)
                  Positioned(
                    bottom: 1,
                    right: 1,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: WAColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: WAColors.background,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            // Contenido
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          style: const TextStyle(
                            color: WAColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          color: chat.unreadCount > 0
                              ? WAColors.primary
                              : WAColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (chat.isSent) ...[
                        Icon(
                          chat.isRead ? Icons.done_all : Icons.done,
                          size: 16,
                          color: chat.isRead
                              ? const Color(0xFF53BDEB)
                              : WAColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          style: const TextStyle(
                            color: WAColors.textSecondary,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (chat.unreadCount > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: const BoxDecoration(
                            color: WAColors.unread,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Text(
                            chat.unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── TAB: Estado ─────────────────────────────────────────────────────────────
class StatusTab extends StatelessWidget {
  const StatusTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          children: [
            // Mi estado
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                'Mi estado',
                style: TextStyle(
                  color: WAColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            StatusTile(
              item: statuses.first,
              subtitle: 'Toca para añadir una actualización de estado',
            ),
            const SizedBox(height: 8),
            Container(height: 1, color: WAColors.divider),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                'Actualizaciones recientes',
                style: TextStyle(
                  color: WAColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ...statuses
                .skip(1)
                .map((s) => StatusTile(item: s, subtitle: 'Hace 2 horas')),
          ],
        ),
        Positioned(
          bottom: 20,
          right: 16,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FloatingActionButton.small(
                heroTag: 'txt',
                backgroundColor: WAColors.surfaceVariant,
                onPressed: () {},
                child: const Icon(Icons.edit, color: WAColors.textPrimary),
              ),
              const SizedBox(height: 12),
              FloatingActionButton(
                heroTag: 'cam',
                backgroundColor: WAColors.primary,
                onPressed: () {},
                child: const Icon(Icons.camera_alt, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class StatusTile extends StatelessWidget {
  final StatusItem item;
  final String subtitle;
  const StatusTile({super.key, required this.item, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: item.isMine
          ? Stack(
              children: [
                WAAvatar(
                  text: item.avatarText,
                  color: item.avatarColor,
                  size: 52,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: WAColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 14),
                  ),
                ),
              ],
            )
          : Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: WAColors.primary, width: 2.5),
              ),
              padding: const EdgeInsets.all(2),
              child: WAAvatar(text: item.avatarText, color: item.avatarColor),
            ),
      title: Text(
        item.name,
        style: const TextStyle(
          color: WAColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: WAColors.textSecondary, fontSize: 13),
      ),
    );
  }
}

// ─── TAB: Llamadas ───────────────────────────────────────────────────────────
class CallsTab extends StatelessWidget {
  const CallsTab({super.key});

  static const calls = [
    _CallData('María González', 'MG', Color(0xFF6B4FBB), true, true, '12:30'),
    _CallData('Juan Pérez', 'JP', Color(0xFF2196F3), false, false, 'Ayer'),
    _CallData('Pedro Martínez', 'PM', Color(0xFF26A69A), true, false, 'Ayer'),
    _CallData('Ana Rodríguez', 'AR', Color(0xFFFF7043), false, false, 'Lun'),
    _CallData('Familia 🏠', 'F', Color(0xFFD4526E), true, true, 'Dom'),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                'Recientes',
                style: const TextStyle(
                  color: WAColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ...calls.map((c) => _CallTile(data: c)),
          ],
        ),
        Positioned(
          bottom: 20,
          right: 16,
          child: FloatingActionButton(
            backgroundColor: WAColors.primary,
            onPressed: () {},
            child: const Icon(Icons.add_call, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _CallData {
  final String name;
  final String avatar;
  final Color color;
  final bool isVideo;
  final bool isMissed;
  final String time;

  const _CallData(
    this.name,
    this.avatar,
    this.color,
    this.isVideo,
    this.isMissed,
    this.time,
  );
}

class _CallTile extends StatelessWidget {
  final _CallData data;
  const _CallTile({required this.data});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: WAAvatar(text: data.avatar, color: data.color, size: 50),
      title: Text(
        data.name,
        style: TextStyle(
          color: data.isMissed ? const Color(0xFFFF5555) : WAColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Row(
        children: [
          Icon(
            Icons.call_received,
            size: 14,
            color: data.isMissed ? const Color(0xFFFF5555) : WAColors.primary,
          ),
          const SizedBox(width: 4),
          Text(
            data.time,
            style: const TextStyle(color: WAColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
      trailing: Icon(
        data.isVideo ? Icons.videocam : Icons.call,
        color: WAColors.primary,
      ),
    );
  }
}

// ─── TAB: Comunidades ────────────────────────────────────────────────────────
class CommunitiesTab extends StatelessWidget {
  const CommunitiesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: WAColors.surface,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.group, size: 52, color: WAColors.primary),
            ),
            const SizedBox(height: 24),
            const Text(
              'Comunidades',
              style: TextStyle(
                color: WAColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Organiza tus grupos en comunidades y gestiona el acceso más fácilmente.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: WAColors.textSecondary,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: WAColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Nueva comunidad',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Pantalla de chat ────────────────────────────────────────────────────────
class ChatScreen extends StatefulWidget {
  final ChatItem chat;
  const ChatScreen({super.key, required this.chat});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _hasText = _controller.text.isNotEmpty);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      appBar: AppBar(
        backgroundColor: WAColors.surface,
        leadingWidth: 30,
        titleSpacing: 0,
        title: Row(
          children: [
            Stack(
              children: [
                WAAvatar(
                  text: widget.chat.avatarText,
                  color: widget.chat.avatarColor,
                  size: 40,
                ),
                if (widget.chat.isOnline)
                  Positioned(
                    bottom: 1,
                    right: 1,
                    child: Container(
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration(
                        color: WAColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: WAColors.surface, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chat.name,
                  style: const TextStyle(
                    color: WAColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  widget.chat.isOnline ? 'en línea' : 'última vez hoy',
                  style: const TextStyle(
                    color: WAColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: WAColors.icon),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call, color: WAColors.icon),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: WAColors.icon),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Mensajes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(message: messages[index]);
              },
            ),
          ),
          // Barra de input
          Container(
            color: WAColors.background,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: WAColors.surface,
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.emoji_emotions_outlined,
                            color: WAColors.icon,
                          ),
                          onPressed: () {},
                        ),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            style: const TextStyle(color: WAColors.textPrimary),
                            decoration: const InputDecoration(
                              hintText: 'Mensaje',
                              hintStyle: TextStyle(
                                color: WAColors.textSecondary,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            maxLines: null,
                          ),
                        ),
                        if (!_hasText) ...[
                          IconButton(
                            icon: const Icon(
                              Icons.attach_file,
                              color: WAColors.icon,
                            ),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.camera_alt,
                              color: WAColors.icon,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: WAColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _hasText ? Icons.send : Icons.mic,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final Message message;
  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isMe ? WAColors.bubble : WAColors.bubbleIn,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(message.isMe ? 16 : 4),
            bottomRight: Radius.circular(message.isMe ? 4 : 16),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.text,
              style: const TextStyle(
                color: WAColors.textPrimary,
                fontSize: 15,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: const TextStyle(
                    color: WAColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
                if (message.isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.isRead ? Icons.done_all : Icons.done,
                    size: 14,
                    color: message.isRead
                        ? const Color(0xFF53BDEB)
                        : WAColors.textSecondary,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Widgets reutilizables ───────────────────────────────────────────────────
class WAAvatar extends StatelessWidget {
  final String text;
  final Color color;
  final double size;

  const WAAvatar({
    super.key,
    required this.text,
    required this.color,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        text.length > 2 ? text.substring(0, 2) : text,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.32,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
