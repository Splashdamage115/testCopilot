import 'package:flutter/material.dart';
import 'package:tea_company/models/tea.dart';

class TeaCard extends StatefulWidget {
  final Tea tea;

  const TeaCard({super.key, required this.tea});

  @override
  State<TeaCard> createState() => _TeaCardState();
}

class _TeaCardState extends State<TeaCard> {
  bool _hovering = false;

  static const Map<String, Color> _categoryColors = {
    'Green': Color(0xFF4CAF50),
    'Black': Color(0xFF5D4037),
    'White': Color(0xFFB0BEC5),
    'Oolong': Color(0xFF8D6E63),
    'Herbal': Color(0xFF66BB6A),
    'Pu-erh': Color(0xFF795548),
  };

  Color get _categoryColor =>
      _categoryColors[widget.tea.category] ?? const Color(0xFF8BC34A);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()
          ..translate(0.0, _hovering ? -6.0 : 0.0),
        child: Card(
          elevation: _hovering ? 12 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildImageArea(),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageArea() {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _categoryColor.withOpacity(0.7),
            _categoryColor,
          ],
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              widget.tea.emoji,
              style: const TextStyle(fontSize: 72),
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: _CategoryChip(category: widget.tea.category, color: _categoryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.tea.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E4A1E),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            widget.tea.origin,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.tea.description,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[700],
              height: 1.4,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          _buildBenefits(),
          const SizedBox(height: 16),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildBenefits() {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: widget.tea.benefits.map((b) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: _categoryColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _categoryColor.withOpacity(0.3)),
          ),
          child: Text(
            b,
            style: TextStyle(
              fontSize: 11,
              color: _categoryColor.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$${widget.tea.price.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2E7D32),
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Add to Cart'),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String category;
  final Color color;

  const _CategoryChip({required this.category, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        category,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
