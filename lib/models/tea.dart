class Tea {
  final String id;
  final String name;
  final String origin;
  final String description;
  final double price;
  final String category;
  final String emoji;
  final List<String> benefits;

  const Tea({
    required this.id,
    required this.name,
    required this.origin,
    required this.description,
    required this.price,
    required this.category,
    required this.emoji,
    required this.benefits,
  });
}

const List<Tea> kTeas = [
  Tea(
    id: '1',
    name: 'Golden Dragon Oolong',
    origin: 'Fujian, China',
    description:
        'A semi-oxidized tea with a rich, toasty aroma and hints of caramel and orchid. '
        'Perfect for any time of day.',
    price: 18.99,
    category: 'Oolong',
    emoji: '🐉',
    benefits: ['Antioxidant-rich', 'Aids digestion', 'Boosts metabolism'],
  ),
  Tea(
    id: '2',
    name: 'Misty Mountain Green',
    origin: 'Yunnan, China',
    description:
        'Hand-picked from high-altitude gardens, this delicate green tea delivers '
        'a smooth, grassy flavour with a sweet floral finish.',
    price: 14.99,
    category: 'Green',
    emoji: '🌿',
    benefits: ['Rich in L-theanine', 'Calming effect', 'High in antioxidants'],
  ),
  Tea(
    id: '3',
    name: 'Darjeeling First Flush',
    origin: 'Darjeeling, India',
    description:
        'Harvested during the very first spring plucking, this prized black tea '
        'boasts a light, muscatel character with floral and fruity notes.',
    price: 22.99,
    category: 'Black',
    emoji: '🍵',
    benefits: ['Natural caffeine', 'Improves focus', 'Heart-healthy'],
  ),
  Tea(
    id: '4',
    name: 'Silver Needle White',
    origin: 'Fujian, China',
    description:
        'The most delicate of all teas — crafted from unopened buds only, '
        'giving a subtly sweet, honeyed brew with a silky texture.',
    price: 29.99,
    category: 'White',
    emoji: '☁️',
    benefits: ['Gentle caffeine', 'Anti-inflammatory', 'Skin-friendly'],
  ),
  Tea(
    id: '5',
    name: 'Peppermint Breeze',
    origin: 'Oregon, USA',
    description:
        'A caffeine-free herbal infusion bursting with fresh, cooling peppermint. '
        'Soothing and refreshing hot or iced.',
    price: 9.99,
    category: 'Herbal',
    emoji: '🌱',
    benefits: ['Caffeine-free', 'Soothes digestion', 'Relieves headaches'],
  ),
  Tea(
    id: '6',
    name: 'Aged Pu-erh Reserve',
    origin: 'Yunnan, China',
    description:
        'A rare, aged fermented tea with an earthy, woody depth and a naturally '
        'smooth finish that improves with every steep.',
    price: 34.99,
    category: 'Pu-erh',
    emoji: '🍂',
    benefits: ['Probiotic properties', 'Aids weight loss', 'Lowers cholesterol'],
  ),
  Tea(
    id: '7',
    name: 'Hibiscus Sunset',
    origin: 'Egypt',
    description:
        'A vibrant ruby-red herbal blend of dried hibiscus petals with a tart, '
        'cranberry-like flavour. Beautiful hot or as an iced tea.',
    price: 11.99,
    category: 'Herbal',
    emoji: '🌺',
    benefits: ['High in Vitamin C', 'Supports blood pressure', 'Caffeine-free'],
  ),
  Tea(
    id: '8',
    name: 'Sencha Supreme',
    origin: 'Shizuoka, Japan',
    description:
        'Japan\'s most beloved everyday green tea — steamed to perfection for '
        'a bright, vegetal, umami-rich flavour with a crisp finish.',
    price: 16.99,
    category: 'Green',
    emoji: '🎋',
    benefits: ['High catechin content', 'Boosts immunity', 'Freshens breath'],
  ),
];
