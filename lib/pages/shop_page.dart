import 'package:flutter/material.dart';
import 'package:tea_company/models/tea.dart';
import 'package:tea_company/widgets/app_nav_bar.dart';
import 'package:tea_company/widgets/tea_card.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  String _selectedCategory = 'All';

  static const _categories = [
    'All',
    'Green',
    'Black',
    'White',
    'Oolong',
    'Herbal',
    'Pu-erh',
  ];

  List<Tea> get _filteredTeas {
    if (_selectedCategory == 'All') return kTeas;
    return kTeas.where((t) => t.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: const AppNavBar(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverToBoxAdapter(child: _buildFilterBar()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
            sliver: _buildGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
        ),
      ),
      child: Column(
        children: [
          const Text(
            '🛒 Our Tea Shop',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Browse our curated collection of premium teas from around the world.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.85),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filter by category',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF555555),
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categories.map((cat) {
                final selected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: const Color(0xFF2E7D32),
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : const Color(0xFF555555),
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    ),
                    backgroundColor: const Color(0xFFF1F8E9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: selected
                            ? const Color(0xFF2E7D32)
                            : const Color(0xFFB5CBAD),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${_filteredTeas.length} tea${_filteredTeas.length == 1 ? '' : 's'} found',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    if (_filteredTeas.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 80),
          child: Center(
            child: Column(
              children: [
                const Text('🍵', style: TextStyle(fontSize: 60)),
                const SizedBox(height: 16),
                Text(
                  'No teas found for "$_selectedCategory".',
                  style: const TextStyle(fontSize: 16, color: Color(0xFF555555)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) => TeaCard(tea: _filteredTeas[index]),
        childCount: _filteredTeas.length,
      ),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 340,
        mainAxisSpacing: 24,
        crossAxisSpacing: 24,
        childAspectRatio: 0.72,
      ),
    );
  }
}
