import 'package:flutter/material.dart';
import '../theme/fiumicello_theme.dart';
import '../data/mock_menu.dart';
import '../widgets/product_card.dart';

class MenuScreen extends StatefulWidget {
  final String locationName;
  
  const MenuScreen({super.key, required this.locationName});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Category> _categories = Category.values;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 200.0,
              pinned: true,
              floating: false,
              backgroundColor: FiumicelloColors.pureWhite,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: FiumicelloColors.turquoiseTyrrhenian),
                onPressed: () => Navigator.of(context).pop(), // Just for demo flow
              ),
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  widget.locationName,
                  style: TextStyle(
                    color: innerBoxIsScrolled ? FiumicelloColors.charcoal : Colors.white,
                    fontSize: 16,
                  ),
                ),
                background: Container(
                  color: FiumicelloColors.charcoal,
                  // Placeholder for hero image
                  child: Center(
                    child: Icon(Icons.restaurant, size: 80, color: Colors.white24),
                  ),
                ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  labelColor: FiumicelloColors.turquoiseTyrrhenian,
                  unselectedLabelColor: FiumicelloColors.pebbleGrey,
                  indicatorColor: FiumicelloColors.turquoiseTyrrhenian,
                  tabs: _categories.map((c) => Tab(text: c.name.toUpperCase())).toList(),
                ),
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: _categories.map((category) {
            final products = menuItems.where((p) => p.category == category).toList();
            
            if (products.isEmpty) {
              return const Center(child: Text("Coming Soon"));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Responsive logic could go here
                childAspectRatio: 0.75, // Adjust for card height
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                  onAdd: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added ${products[index].name} to cart')),
                    );
                  },
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height + 1; // +1 for border
  @override
  double get maxExtent => _tabBar.preferredSize.height + 1;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white.withOpacity(0.95), // Frosted glass effect simulation
      child: Column(
        children: [
          _tabBar,
          const Divider(height: 1, thickness: 1),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
