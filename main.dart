import 'package:flutter/material.dart';

void main() => runApp(const FoodDeliveryApp());

const kPrimary = Color(0xFFFF6B35);
const kDark = Color(0xFF1A1A2E);
const kBg = Color(0xFFFFF8F3);

class Food {
  const Food(this.name, this.desc, this.price, this.rating, this.time, this.emoji, this.color);
  final String name;
  final String desc;
  final int price;
  final double rating;
  final String time;
  final String emoji;
  final Color color;
}

const foods = <Food>[
  Food('Chicken Biryani', 'Seeraga samba rice, raita, salna', 240, 4.8, '25 min', '🍛', Color(0xFFFFE3D3)),
  Food('Masala Dosa', 'Crisp dosa, sambar, coconut chutney', 120, 4.7, '15 min', '🫓', Color(0xFFFFF0C9)),
  Food('Paneer Butter Masala', 'Creamy tomato gravy, 2 butter naans', 210, 4.6, '20 min', '🧀', Color(0xFFFFD9E0)),
  Food('Veg Fried Rice', 'Smoky wok rice, spring onions', 160, 4.5, '18 min', '🍚', Color(0xFFD9F2E2)),
  Food('Filter Coffee', 'Strong, frothy, traditional', 60, 4.9, '5 min', '☕', Color(0xFFE8DCCB)),
];

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Delivery UI',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  String _category = 'All';
  final _categories = ['All', 'Biryani', 'South Indian', 'North Indian', 'Chinese', 'Beverages'];

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), const CartScreen(), const TrackingScreen(), const ProfileScreen()];
    return Scaffold(
      body: SafeArea(child: pages[_tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), selectedIcon: Icon(Icons.shopping_bag), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.delivery_dining_outlined), selectedIcon: Icon(Icons.delivery_dining), label: 'Track'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _home() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Deliver to', style: TextStyle(color: Colors.grey, fontSize: 13)),
                Row(children: [
                  Icon(Icons.location_on, color: kPrimary, size: 18),
                  Text(' Chennai, India', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                ]),
              ],
            ),
            CircleAvatar(
              radius: 24,
              backgroundColor: kPrimary.withValues(alpha: 0.15),
              child: const Text('A', style: TextStyle(color: kPrimary, fontWeight: FontWeight.bold, fontSize: 20)),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text('What are you\ncraving today?', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.15, color: kDark)),
        const SizedBox(height: 18),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search biryani, dosa, coffee…',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final selected = _category == _categories[i];
              return ChoiceChip(
                label: Text(_categories[i]),
                selected: selected,
                onSelected: (_) => setState(() => _category = _categories[i]),
                selectedColor: kPrimary,
                labelStyle: TextStyle(color: selected ? Colors.white : kDark, fontWeight: FontWeight.w600),
                backgroundColor: Colors.white,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              );
            },
          ),
        ),
        const SizedBox(height: 22),
        const Text('Popular near you', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: kDark)),
        const SizedBox(height: 14),
        ...foods.map((food) => _FoodCard(food: food)),
      ],
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({required this.food});
  final Food food;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(color: food.color, borderRadius: BorderRadius.circular(18)),
            alignment: Alignment.center,
            child: Text(food.emoji, style: const TextStyle(fontSize: 42)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kDark)),
                const SizedBox(height: 4),
                Text(food.desc, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFFFB800), size: 17),
                    Text(' ${food.rating}  ·  ${food.time}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const Spacer(),
                    Text('₹${food.price}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kPrimary)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(food: food))),
            style: FilledButton.styleFrom(backgroundColor: kPrimary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            child: const Text('ADD'),
          ),
        ],
      ),
    );
  }
}

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.food});
  final Food food;
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _qty = 1;
  final _addons = {'Extra cheese': 40, 'Extra spicy': 0, 'Add raita': 30};
  final _selected = <String>{};

  int get _total => widget.food.price * _qty + _selected.fold(0, (sum, a) => sum + (_addons[a] ?? 0));

  @override
  Widget build(BuildContext context) {
    final food = widget.food;
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 320,
            width: double.infinity,
            color: food.color,
            child: SafeArea(
              child: Stack(
                children: [
                  Center(child: Text(food.emoji, style: const TextStyle(fontSize: 150))),
                  Positioned(
                    left: 16,
                    top: 8,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(22),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(food.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: kDark))),
                    Text('₹${food.price}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: kPrimary)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(food.desc, style: const TextStyle(color: Colors.grey, fontSize: 15, height: 1.45)),
                const SizedBox(height: 14),
                Row(children: [
                  const Icon(Icons.star, color: Color(0xFFFFB800), size: 19),
                  Text(' ${food.rating}   ', style: const TextStyle(fontWeight: FontWeight.w700)),
                  const Icon(Icons.timer_outlined, size: 19),
                  Text(' ${food.time}', style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 26),
                const Text('Add-ons', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ..._addons.entries.map((e) => CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(e.key),
                      secondary: Text(e.value == 0 ? 'Free' : '+₹${e.value}'),
                      value: _selected.contains(e.key),
                      activeColor: kPrimary,
                      onChanged: (v) => setState(() => v! ? _selected.add(e.key) : _selected.remove(e.key)),
                    )),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Quantity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    Row(children: [
                      IconButton.filledTonal(onPressed: () => setState(() => _qty = _qty > 1 ? _qty - 1 : 1), icon: const Icon(Icons.remove)),
                      Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text('$_qty', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800))),
                      IconButton.filled(onPressed: () => setState(() => _qty++), icon: const Icon(Icons.add), style: IconButton.styleFrom(backgroundColor: kPrimary)),
                    ]),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 26),
            child: FilledButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
              style: FilledButton.styleFrom(backgroundColor: kPrimary, minimumSize: const Size.fromHeight(58), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
              child: Text('Add to cart  ·  ₹$_total', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Text('Your cart', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kDark)),
        const SizedBox(height: 20),
        _cartRow(foods[0], 1),
        _cartRow(foods[4], 2),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: const Column(
            children: [
              _BillRow('Subtotal', '₹360'),
              _BillRow('Delivery fee', '₹30'),
              _BillRow('Taxes', '₹18'),
              Divider(height: 26),
              _BillRow('Total', '₹408', bold: true),
            ],
          ),
        ),
        const SizedBox(height: 22),
        FilledButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Scaffold(body: SafeArea(child: TrackingScreen())))),
          style: FilledButton.styleFrom(backgroundColor: kPrimary, minimumSize: const Size.fromHeight(58), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
          child: const Text('Place order  ·  ₹408', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }

  Widget _cartRow(Food food, int qty) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Container(width: 58, height: 58, decoration: BoxDecoration(color: food.color, borderRadius: BorderRadius.circular(14)), alignment: Alignment.center, child: Text(food.emoji, style: const TextStyle(fontSize: 30))),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(food.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          Text('Qty $qty', style: const TextStyle(color: Colors.grey)),
        ])),
        Text('₹${food.price * qty}', style: const TextStyle(fontWeight: FontWeight.w800, color: kPrimary, fontSize: 16)),
      ]),
    );
  }
}

class _BillRow extends StatelessWidget {
  const _BillRow(this.label, this.value, {this.bold = false});
  final String label;
  final String value;
  final bool bold;
  @override
  Widget build(BuildContext context) {
    final style = TextStyle(fontSize: bold ? 18 : 15, fontWeight: bold ? FontWeight.w800 : FontWeight.w500, color: bold ? kDark : Colors.black87);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: style), Text(value, style: style)]),
    );
  }
}

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const steps = [
      ('Order confirmed', 'We received your order', true),
      ('Preparing', 'The kitchen is cooking', true),
      ('On the way', 'Rider picked up your food', true),
      ('Delivered', 'Enjoy your meal', false),
    ];
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Text('Live tracking', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kDark)),
        const SizedBox(height: 8),
        const Text('Arriving in 12 min', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: kPrimary)),
        const SizedBox(height: 24),
        Container(
          height: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(colors: [Color(0xFFDCEEFF), Color(0xFFFFE3D3)]),
          ),
          child: const Center(child: Text('🛵', style: TextStyle(fontSize: 76))),
        ),
        const SizedBox(height: 26),
        ...steps.map((s) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: s.$3 ? kPrimary : Colors.grey.shade300,
                child: Icon(s.$3 ? Icons.check : Icons.more_horiz, color: Colors.white),
              ),
              title: Text(s.$1, style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(s.$2),
            )),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: const [
        CircleAvatar(radius: 42, backgroundColor: kPrimary, child: Text('A', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold))),
        SizedBox(height: 16),
        Center(child: Text('Aaditya P', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800))),
        Center(child: Text('Flutter UI by Aaditya', style: TextStyle(color: Colors.grey))),
      ],
    );
  }
}
