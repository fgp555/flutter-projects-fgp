import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const CluelessApp());
}

// ─── Paleta Clueless ─────────────────────────────────────────────────────────
class CL {
  static const bg = Color(0xFFFDF6F0);
  static const pink = Color(0xFFF7C5D0);
  static const pinkDeep = Color(0xFFE8829A);
  static const yellow = Color(0xFFFFF0A0);
  static const yellowDeep = Color(0xFFE8C840);
  static const black = Color(0xFF1A1A2E);
  static const white = Color(0xFFFFFFFF);
  static const lilac = Color(0xFFE8D5F5);
  static const mint = Color(0xFFD0F0E8);
  static const textBody = Color(0xFF4A3F55);
  static const textMuted = Color(0xFF9B8FA8);
  static const card = Color(0xFFFFFFFF);
  static const border = Color(0xFFEEE0F0);
}

// ─── Modelos ─────────────────────────────────────────────────────────────────
enum ClothingCategory { top, bottom, shoes, bag, accessory }

class ClothingItem {
  final String id;
  final String name;
  final String brand;
  final ClothingCategory category;
  final Color color;
  final String emoji;
  final List<String> tags;

  const ClothingItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.color,
    required this.emoji,
    required this.tags,
  });
}

class Outfit {
  final String name;
  final ClothingItem? top;
  final ClothingItem? bottom;
  final ClothingItem? shoes;
  final ClothingItem? bag;
  final ClothingItem? accessory;

  const Outfit({
    required this.name,
    this.top,
    this.bottom,
    this.shoes,
    this.bag,
    this.accessory,
  });

  List<ClothingItem?> get items => [top, bottom, shoes, bag, accessory];
}

// ─── Armario de datos ────────────────────────────────────────────────────────
final wardrobe = {
  ClothingCategory.top: [
    const ClothingItem(id: 't1', name: 'Blazer a cuadros', brand: 'Plaid & Co', category: ClothingCategory.top, color: Color(0xFFFFF0A0), emoji: '🟡', tags: ['preppy', 'clásico']),
    const ClothingItem(id: 't2', name: 'Crop top rosa', brand: 'Bubble', category: ClothingCategory.top, color: Color(0xFFF7C5D0), emoji: '🩷', tags: ['casual', 'cute']),
    const ClothingItem(id: 't3', name: 'Sweater blanco', brand: 'Cream Label', category: ClothingCategory.top, color: Color(0xFFFFFFFF), emoji: '🤍', tags: ['clásico', 'versátil']),
    const ClothingItem(id: 't4', name: 'Blusa lila', brand: 'Pastel Ave', category: ClothingCategory.top, color: Color(0xFFE8D5F5), emoji: '💜', tags: ['romántico']),
    const ClothingItem(id: 't5', name: 'Polo navy', brand: 'Prep School', category: ClothingCategory.top, color: Color(0xFF3A5A8C), emoji: '🔵', tags: ['preppy']),
  ],
  ClothingCategory.bottom: [
    const ClothingItem(id: 'b1', name: 'Mini falda amarilla', brand: 'Plaid & Co', category: ClothingCategory.bottom, color: Color(0xFFFFF0A0), emoji: '💛', tags: ['preppy', 'iconic']),
    const ClothingItem(id: 'b2', name: 'Pantalón a cuadros', brand: 'Plaid & Co', category: ClothingCategory.bottom, color: Color(0xFFF7C5D0), emoji: '🩷', tags: ['preppy']),
    const ClothingItem(id: 'b3', name: 'Falda plisada blanca', brand: 'Tennis Club', category: ClothingCategory.bottom, color: Color(0xFFFFFFFF), emoji: '🤍', tags: ['clásico', 'sport']),
    const ClothingItem(id: 'b4', name: 'Jeans tiro alto', brand: 'Denim Darling', category: ClothingCategory.bottom, color: Color(0xFF6B8EC9), emoji: '💙', tags: ['casual']),
    const ClothingItem(id: 'b5', name: 'Mini falda negra', brand: 'Noir', category: ClothingCategory.bottom, color: Color(0xFF1A1A2E), emoji: '🖤', tags: ['clásico', 'versátil']),
  ],
  ClothingCategory.shoes: [
    const ClothingItem(id: 's1', name: 'Mary Janes rosadas', brand: 'Sole Candy', category: ClothingCategory.shoes, color: Color(0xFFE8829A), emoji: '🩰', tags: ['cute', 'romántico']),
    const ClothingItem(id: 's2', name: 'Loafers negros', brand: 'Prep Step', category: ClothingCategory.shoes, color: Color(0xFF1A1A2E), emoji: '👞', tags: ['preppy', 'clásico']),
    const ClothingItem(id: 's3', name: 'Sneakers blancos', brand: 'Clean Kicks', category: ClothingCategory.shoes, color: Color(0xFFFFFFFF), emoji: '👟', tags: ['casual', 'sport']),
    const ClothingItem(id: 's4', name: 'Tacones amarillos', brand: 'Heel Yeah', category: ClothingCategory.shoes, color: Color(0xFFE8C840), emoji: '👠', tags: ['glam', 'iconic']),
  ],
  ClothingCategory.bag: [
    const ClothingItem(id: 'bg1', name: 'Mini bag rosa', brand: 'Chérie', category: ClothingCategory.bag, color: Color(0xFFF7C5D0), emoji: '👛', tags: ['cute']),
    const ClothingItem(id: 'bg2', name: 'Backpack a cuadros', brand: 'Plaid & Co', category: ClothingCategory.bag, color: Color(0xFFFFF0A0), emoji: '🎒', tags: ['preppy', 'iconic']),
    const ClothingItem(id: 'bg3', name: 'Tote de paja', brand: 'Summer Edit', category: ClothingCategory.bag, color: Color(0xFFD4A96A), emoji: '🛍️', tags: ['casual']),
    const ClothingItem(id: 'bg4', name: 'Bolso negro', brand: 'Noir', category: ClothingCategory.bag, color: Color(0xFF1A1A2E), emoji: '👜', tags: ['clásico']),
  ],
  ClothingCategory.accessory: [
    const ClothingItem(id: 'a1', name: 'Diadema de mariposas', brand: 'Pixie Clips', category: ClothingCategory.accessory, color: Color(0xFFF7C5D0), emoji: '🦋', tags: ['cute', 'iconic']),
    const ClothingItem(id: 'a2', name: 'Sombrero de paja', brand: 'Golden Hour', category: ClothingCategory.accessory, color: Color(0xFFD4A96A), emoji: '👒', tags: ['verano']),
    const ClothingItem(id: 'a3', name: 'Gafas corazón', brand: 'Rose View', category: ClothingCategory.accessory, color: Color(0xFFE8829A), emoji: '🕶️', tags: ['iconic', 'glam']),
    const ClothingItem(id: 'a4', name: 'Scrunchie lila', brand: 'Twist & Shout', category: ClothingCategory.accessory, color: Color(0xFFE8D5F5), emoji: '🎀', tags: ['cute']),
    const ClothingItem(id: 'a5', name: 'Collar de perlas', brand: 'Lady Pearl', category: ClothingCategory.accessory, color: Color(0xFFFFFFFF), emoji: '📿', tags: ['clásico', 'romántico']),
  ],
};

final savedOutfits = [
  Outfit(
    name: 'Totally outfit',
    top: wardrobe[ClothingCategory.top]![0],
    bottom: wardrobe[ClothingCategory.bottom]![0],
    shoes: wardrobe[ClothingCategory.shoes]![3],
    bag: wardrobe[ClothingCategory.bag]![1],
    accessory: wardrobe[ClothingCategory.accessory]![0],
  ),
  Outfit(
    name: 'As if!',
    top: wardrobe[ClothingCategory.top]![2],
    bottom: wardrobe[ClothingCategory.bottom]![2],
    shoes: wardrobe[ClothingCategory.shoes]![0],
    bag: wardrobe[ClothingCategory.bag]![0],
    accessory: wardrobe[ClothingCategory.accessory]![4],
  ),
  Outfit(
    name: 'Whatever',
    top: wardrobe[ClothingCategory.top]![1],
    bottom: wardrobe[ClothingCategory.bottom]![3],
    shoes: wardrobe[ClothingCategory.shoes]![2],
    bag: wardrobe[ClothingCategory.bag]![2],
    accessory: wardrobe[ClothingCategory.accessory]![1],
  ),
];

// ─── App ─────────────────────────────────────────────────────────────────────
class CluelessApp extends StatelessWidget {
  const CluelessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clueless Closet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Georgia',
        scaffoldBackgroundColor: CL.bg,
        colorScheme: const ColorScheme.light(
          primary: CL.pinkDeep,
          secondary: CL.yellowDeep,
          surface: CL.card,
        ),
        useMaterial3: true,
      ),
      home: const MainNav(),
    );
  }
}

// ─── Navegación principal ────────────────────────────────────────────────────
class MainNav extends StatefulWidget {
  const MainNav({super.key});

  @override
  State<MainNav> createState() => _MainNavState();
}

class _MainNavState extends State<MainNav> {
  int _page = 0;

  final _pages = const [
    PlannerScreen(),
    WardrobeScreen(),
    SavedOutfitsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_page],
      bottomNavigationBar: _CLBottomNav(
        current: _page,
        onTap: (i) => setState(() => _page = i),
      ),
    );
  }
}

class _CLBottomNav extends StatelessWidget {
  final int current;
  final ValueChanged<int> onTap;

  const _CLBottomNav({required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.auto_awesome, 'Planear'),
      (Icons.checkroom, 'Armario'),
      (Icons.bookmark_rounded, 'Guardados'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: CL.white,
        border: Border(top: BorderSide(color: CL.border, width: 1.5)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = current == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        items[i].$1,
                        color: active ? CL.pinkDeep : CL.textMuted,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[i].$2,
                        style: TextStyle(
                          color: active ? CL.pinkDeep : CL.textMuted,
                          fontSize: 11,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                          letterSpacing: 0.3,
                        ),
                      ),
                      if (active)
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          width: 20,
                          height: 3,
                          decoration: BoxDecoration(
                            color: CL.pinkDeep,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ─── PLANNER SCREEN ───────────────────────────────────────────────────────────
class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen>
    with TickerProviderStateMixin {
  final _rng = Random();

  ClothingItem? _top;
  ClothingItem? _bottom;
  ClothingItem? _shoes;
  ClothingItem? _bag;
  ClothingItem? _accessory;

  bool _isAnimating = false;

  late List<AnimationController> _slotControllers;
  late List<Animation<double>> _slotAnimations;

  @override
  void initState() {
    super.initState();
    _slotControllers = List.generate(
      5,
      (i) => AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 400 + i * 120),
      ),
    );
    _slotAnimations = _slotControllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.elasticOut))
        .toList();
    _randomize(initial: true);
  }

  @override
  void dispose() {
    for (final c in _slotControllers) c.dispose();
    super.dispose();
  }

  void _randomize({bool initial = false}) async {
    if (_isAnimating) return;
    setState(() => _isAnimating = true);

    for (final c in _slotControllers) c.reset();

    setState(() {
      _top = _pick(ClothingCategory.top);
      _bottom = _pick(ClothingCategory.bottom);
      _shoes = _pick(ClothingCategory.shoes);
      _bag = _pick(ClothingCategory.bag);
      _accessory = _pick(ClothingCategory.accessory);
    });

    for (int i = 0; i < _slotControllers.length; i++) {
      await Future.delayed(Duration(milliseconds: initial ? 0 : 80 * i));
      if (mounted) _slotControllers[i].forward();
    }

    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) setState(() => _isAnimating = false);
  }

  ClothingItem _pick(ClothingCategory cat) {
    final list = wardrobe[cat]!;
    return list[_rng.nextInt(list.length)];
  }

  void _saveOutfit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Text('✨ ', style: TextStyle(fontSize: 18)),
            Text('¡Outfit guardado! As if you needed saving.',
                style: TextStyle(fontFamily: 'Georgia')),
          ],
        ),
        backgroundColor: CL.pinkDeep,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Clueless Closet',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: CL.black,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Text(
                      '¿Qué me pongo hoy?',
                      style: TextStyle(
                        fontSize: 14,
                        color: CL.textMuted,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: CL.pink,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Center(
                    child: Text('💅', style: TextStyle(fontSize: 20)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _SlotCard(
                    label: 'TOP',
                    item: _top,
                    animation: _slotAnimations[0],
                    accentColor: CL.pink,
                    onTap: () => _showSwap(ClothingCategory.top),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: _SlotCard(
                          label: 'BOTTOM',
                          item: _bottom,
                          animation: _slotAnimations[1],
                          accentColor: CL.yellow,
                          height: 130,
                          onTap: () => _showSwap(ClothingCategory.bottom),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: _SlotCard(
                          label: 'BAG',
                          item: _bag,
                          animation: _slotAnimations[3],
                          accentColor: CL.lilac,
                          height: 130,
                          onTap: () => _showSwap(ClothingCategory.bag),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _SlotCard(
                          label: 'SHOES',
                          item: _shoes,
                          animation: _slotAnimations[2],
                          accentColor: CL.mint,
                          height: 110,
                          onTap: () => _showSwap(ClothingCategory.shoes),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _SlotCard(
                          label: 'ACC',
                          item: _accessory,
                          animation: _slotAnimations[4],
                          accentColor: CL.pink,
                          height: 110,
                          onTap: () => _showSwap(ClothingCategory.accessory),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _VibeRating(items: [_top, _bottom, _shoes, _bag, _accessory]),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Row(
              children: [
                Expanded(
                  child: _CLButton(
                    label: '✨ Randomize',
                    isPrimary: true,
                    isLoading: _isAnimating,
                    onTap: () => _randomize(),
                  ),
                ),
                const SizedBox(width: 12),
                _CLButton(
                  label: '🔖',
                  isPrimary: false,
                  onTap: _saveOutfit,
                  width: 56,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSwap(ClothingCategory category) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _SwapSheet(
        category: category,
        onSelect: (item) {
          setState(() {
            switch (category) {
              case ClothingCategory.top: _top = item;
              case ClothingCategory.bottom: _bottom = item;
              case ClothingCategory.shoes: _shoes = item;
              case ClothingCategory.bag: _bag = item;
              case ClothingCategory.accessory: _accessory = item;
            }
          });
        },
      ),
    );
  }
}

// ─── Slot Card ───────────────────────────────────────────────────────────────
class _SlotCard extends StatelessWidget {
  final String label;
  final ClothingItem? item;
  final Animation<double> animation;
  final Color accentColor;
  final double? height;
  final VoidCallback? onTap;

  const _SlotCard({
    required this.label,
    required this.item,
    required this.animation,
    required this.accentColor,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: animation,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: height ?? 140,
          decoration: BoxDecoration(
            color: CL.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: accentColor, width: 2),
            boxShadow: [
              BoxShadow(
                color: accentColor.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -10,
                bottom: -10,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: CL.black,
                          letterSpacing: 1.2,
                          fontFamily: 'Georgia',
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (item != null) ...[
                      Text(item!.emoji, style: const TextStyle(fontSize: 32)),
                      const SizedBox(height: 4),
                      Text(
                        item!.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: CL.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        item!.brand,
                        style: const TextStyle(
                          fontSize: 10,
                          color: CL.textMuted,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Icon(Icons.swap_horiz_rounded,
                    color: accentColor.withOpacity(0.6), size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Vibe Rating ─────────────────────────────────────────────────────────────
class _VibeRating extends StatelessWidget {
  final List<ClothingItem?> items;
  const _VibeRating({required this.items});

  String _getVibe() {
    final tags = items.whereType<ClothingItem>().expand((i) => i.tags).toList();
    final counts = <String, int>{};
    for (final t in tags) counts[t] = (counts[t] ?? 0) + 1;
    if (counts.isEmpty) return 'undefined';
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.first.key;
  }

  String _getScore() {
    final count = items.whereType<ClothingItem>().length;
    return '${(count * 18 + 10).clamp(0, 100)}%';
  }

  @override
  Widget build(BuildContext context) {
    final vibe = _getVibe();
    final score = _getScore();
    const vibeEmojis = {
      'preppy': '🎀', 'clásico': '✨', 'cute': '💕', 'romántico': '🌸',
      'casual': '😎', 'iconic': '⭐', 'glam': '💫', 'sport': '🏅',
      'verano': '🌻', 'versátil': '🌈',
    };
    final vibeEmoji = vibeEmojis[vibe] ?? '💅';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [CL.pink.withOpacity(0.4), CL.yellow.withOpacity(0.4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CL.border, width: 1.5),
      ),
      child: Row(
        children: [
          Text(vibeEmoji, style: const TextStyle(fontSize: 36)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'VIBE CHECK',
                  style: TextStyle(
                    fontSize: 10, fontWeight: FontWeight.w800,
                    color: CL.textMuted, letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  vibe.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w700,
                    color: CL.black, letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                score,
                style: const TextStyle(
                  fontSize: 28, fontWeight: FontWeight.w800, color: CL.pinkDeep,
                ),
              ),
              const Text(
                'outfit score',
                style: TextStyle(fontSize: 10, color: CL.textMuted, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Swap Sheet ──────────────────────────────────────────────────────────────
class _SwapSheet extends StatelessWidget {
  final ClothingCategory category;
  final ValueChanged<ClothingItem> onSelect;

  const _SwapSheet({required this.category, required this.onSelect});

  String get _categoryName {
    switch (category) {
      case ClothingCategory.top: return 'Tops';
      case ClothingCategory.bottom: return 'Bottoms';
      case ClothingCategory.shoes: return 'Zapatos';
      case ClothingCategory.bag: return 'Bolsos';
      case ClothingCategory.accessory: return 'Accesorios';
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = wardrobe[category]!;

    return Container(
      decoration: const BoxDecoration(
        color: CL.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40, height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: CL.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Row(
            children: [
              Text(
                'Elige $_categoryName',
                style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w700, color: CL.black,
                ),
              ),
              const Spacer(),
              Text(
                '${items.length} prendas',
                style: const TextStyle(fontSize: 13, color: CL.textMuted, fontStyle: FontStyle.italic),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final item = items[i];
                return GestureDetector(
                  onTap: () {
                    onSelect(item);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 120,
                    decoration: BoxDecoration(
                      color: CL.bg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: CL.border, width: 1.5),
                    ),
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item.emoji, style: const TextStyle(fontSize: 36)),
                        const SizedBox(height: 8),
                        Text(
                          item.name,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: CL.black),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.brand,
                          style: const TextStyle(fontSize: 10, color: CL.textMuted, fontStyle: FontStyle.italic),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─── WARDROBE SCREEN ─────────────────────────────────────────────────────────
class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  ClothingCategory _filter = ClothingCategory.top;

  static const _cats = [
    (ClothingCategory.top, 'Tops', '👚'),
    (ClothingCategory.bottom, 'Bottoms', '👗'),
    (ClothingCategory.shoes, 'Zapatos', '👟'),
    (ClothingCategory.bag, 'Bolsos', '👜'),
    (ClothingCategory.accessory, 'Accesorios', '🎀'),
  ];

  @override
  Widget build(BuildContext context) {
    final items = wardrobe[_filter]!;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mi Armario',
                  style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w700,
                    color: CL.black, letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'todas mis cosas fabulosas',
                  style: TextStyle(fontSize: 14, color: CL.textMuted, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: _cats.map((c) {
                final active = _filter == c.$1;
                return GestureDetector(
                  onTap: () => setState(() => _filter = c.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: active ? CL.pinkDeep : CL.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active ? CL.pinkDeep : CL.border,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(c.$3, style: const TextStyle(fontSize: 14)),
                        const SizedBox(width: 4),
                        Text(
                          c.$2,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: active ? CL.white : CL.textBody,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => _WardrobeCard(item: items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _WardrobeCard extends StatelessWidget {
  final ClothingItem item;
  const _WardrobeCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CL.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CL.border, width: 1.5),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12, height: 12,
                decoration: BoxDecoration(
                  color: item.color, shape: BoxShape.circle,
                  border: Border.all(color: CL.border),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: CL.pink,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.tags.first,
                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: CL.black),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Center(child: Text(item.emoji, style: const TextStyle(fontSize: 48))),
          const Spacer(),
          Text(
            item.name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: CL.black),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            item.brand,
            style: const TextStyle(fontSize: 11, color: CL.textMuted, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}

// ─── SAVED OUTFITS ────────────────────────────────────────────────────────────
class SavedOutfitsScreen extends StatelessWidget {
  const SavedOutfitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mis Outfits',
                  style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w700,
                    color: CL.black, letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'looks guardados para brillar',
                  style: TextStyle(fontSize: 14, color: CL.textMuted, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: savedOutfits.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) => _OutfitCard(outfit: savedOutfits[i], index: i),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutfitCard extends StatelessWidget {
  final Outfit outfit;
  final int index;
  const _OutfitCard({required this.outfit, required this.index});

  @override
  Widget build(BuildContext context) {
    final items = outfit.items.whereType<ClothingItem>().toList();
    final gradients = [
      [CL.pink.withOpacity(0.3), CL.yellow.withOpacity(0.2)],
      [CL.lilac.withOpacity(0.3), CL.mint.withOpacity(0.2)],
      [CL.yellow.withOpacity(0.3), CL.pink.withOpacity(0.2)],
    ];
    final g = gradients[index % gradients.length];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: g, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CL.border, width: 1.5),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                outfit.name,
                style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w700,
                  color: CL.black, fontStyle: FontStyle.italic,
                ),
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: CL.textMuted),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: items.map((item) {
              return Container(
                margin: const EdgeInsets.only(right: 10),
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: CL.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: CL.border),
                ),
                child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 26))),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            children: items
                .expand((i) => i.tags)
                .toSet()
                .take(4)
                .map((t) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: CL.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '#$t',
                        style: const TextStyle(fontSize: 11, color: CL.textBody, fontWeight: FontWeight.w500),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ─── Button component ─────────────────────────────────────────────────────────
class _CLButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback? onTap;
  final bool isLoading;
  final double? width;

  const _CLButton({
    required this.label,
    required this.isPrimary,
    this.onTap,
    this.isLoading = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: width,
        height: 52,
        decoration: BoxDecoration(
          color: isPrimary
              ? (isLoading ? CL.pinkDeep.withOpacity(0.5) : CL.pinkDeep)
              : CL.white,
          borderRadius: BorderRadius.circular(26),
          border: isPrimary ? null : Border.all(color: CL.border, width: 1.5),
          boxShadow: isPrimary && !isLoading
              ? [BoxShadow(color: CL.pinkDeep.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 6))]
              : null,
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : Text(
                  label,
                  style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700,
                    color: isPrimary ? CL.white : CL.black,
                    letterSpacing: 0.2,
                  ),
                ),
        ),
      ),
    );
  }
}