import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tea_company/widgets/app_nav_bar.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: const AppNavBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _HeroSection(),
            _FeaturesSection(),
            _FeaturedTeaSection(),
            _TestimonialsSection(),
            _FooterSection(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Hero
// ─────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 520),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B5E20), Color(0xFF388E3C), Color(0xFF66BB6A)],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24,
          vertical: 60,
        ),
        child: isWide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 3, child: _HeroText()),
                  const SizedBox(width: 60),
                  Expanded(flex: 2, child: _HeroIllustration()),
                ],
              )
            : Column(
                children: [
                  _HeroText(),
                  const SizedBox(height: 40),
                  _HeroIllustration(),
                ],
              ),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Discover the Art\nof Tea',
          style: TextStyle(
            fontSize: 52,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Ethically sourced, hand-selected teas from the finest '
          'gardens around the world. Each cup tells a story.',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white.withOpacity(0.88),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 36),
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => context.go('/shop'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF2E7D32),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Explore Our Teas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('☕', style: TextStyle(fontSize: 100)),
            SizedBox(height: 16),
            Text(
              'Premium Tea Selection',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '🌿  50+ Varieties  🌿',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Features
// ─────────────────────────────────────────────
class _FeaturesSection extends StatelessWidget {
  static const _features = [
    (icon: '🌱', title: 'Ethically Sourced', desc: 'All our teas are sourced directly from farms with fair-trade practices.'),
    (icon: '🔬', title: 'Lab Tested', desc: 'Every batch is independently tested for purity, pesticides, and quality.'),
    (icon: '📦', title: 'Free Shipping', desc: 'Complimentary shipping on all orders over \$40 within the USA.'),
    (icon: '♻️', title: 'Eco Packaging', desc: 'All packaging is 100% compostable and plastic-free.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          const Text(
            'Why Leaf & Bloom?',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'We believe great tea starts before the first sip.',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 48),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth > 800 ? 4 : 2;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: _features.map((f) {
                  return SizedBox(
                    width: (constraints.maxWidth - (cols - 1) * 24) / cols,
                    child: _FeatureCard(
                      icon: f.icon,
                      title: f.title,
                      description: f.desc,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FBF6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCEDC8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 36)),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2E4A1E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Featured Tea Strip
// ─────────────────────────────────────────────
class _FeaturedTeaSection extends StatelessWidget {
  static const _picks = [
    (emoji: '🌿', name: 'Misty Mountain Green', tag: 'Best Seller'),
    (emoji: '🐉', name: 'Golden Dragon Oolong', tag: 'Staff Pick'),
    (emoji: '☁️', name: 'Silver Needle White', tag: 'Limited'),
    (emoji: '🍂', name: 'Aged Pu-erh Reserve', tag: 'Rare Find'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF1F8E9),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          const Text(
            'Our Top Picks',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Hand-curated favourites from our collection.',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth > 900
                  ? 4
                  : constraints.maxWidth > 600
                      ? 2
                      : 1;
              return Wrap(
                spacing: 20,
                runSpacing: 20,
                children: _picks.map((p) {
                  return SizedBox(
                    width: (constraints.maxWidth - (cols - 1) * 20) / cols,
                    child: _PickCard(emoji: p.emoji, name: p.name, tag: p.tag),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 40),
          OutlinedButton(
            onPressed: () => context.go('/shop'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2E7D32),
              side: const BorderSide(color: Color(0xFF2E7D32), width: 2),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'View All Teas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _PickCard extends StatelessWidget {
  final String emoji;
  final String name;
  final String tag;

  const _PickCard({required this.emoji, required this.name, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 40)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E4A1E),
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

// ─────────────────────────────────────────────
// Testimonials
// ─────────────────────────────────────────────
class _TestimonialsSection extends StatelessWidget {
  static const _testimonials = [
    (
      name: 'Sarah M.',
      text: 'The Darjeeling First Flush is unlike anything I\'ve had before. Absolutely divine!',
      stars: 5,
    ),
    (
      name: 'James K.',
      text: 'Fast shipping, gorgeous packaging, and the Silver Needle White blew my mind.',
      stars: 5,
    ),
    (
      name: 'Priya R.',
      text: 'I\'ve tried every Oolong on the site. The Golden Dragon is my daily ritual now.',
      stars: 5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          const Text(
            'What Our Customers Say',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth > 800 ? 3 : 1;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: _testimonials.map((t) {
                  return SizedBox(
                    width: (constraints.maxWidth - (cols - 1) * 24) / cols,
                    child: _TestimonialCard(
                      name: t.name,
                      text: t.text,
                      stars: t.stars,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String name;
  final String text;
  final int stars;

  const _TestimonialCard({
    required this.name,
    required this.text,
    required this.stars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FBF6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCEDC8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              stars,
              (_) => const Text('⭐', style: TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '"$text"',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[700],
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '— $name',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2E4A1E),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Footer
// ─────────────────────────────────────────────
class _FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1B5E20),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        children: [
          const Text(
            '🍃 Leaf & Bloom',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Bringing the world\'s finest teas to your cup since 2018.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 24,
            children: ['Home', 'Shop', 'About', 'Blog', 'Contact', 'Privacy Policy'].map(
              (label) => TextButton(
                onPressed: () {},
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 13,
                  ),
                ),
              ),
            ).toList(),
          ),
          const SizedBox(height: 24),
          Text(
            '© 2024 Leaf & Bloom Tea Co.  ·  All rights reserved.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
