import React, { useState } from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  FlatList,
} from 'react-native';

const COLORS = {
  primary: '#4a7c59',
  primaryDark: '#2d5a3d',
  accent: '#c8a96e',
  background: '#faf8f4',
  surface: '#ffffff',
  text: '#2c2c2c',
  textSecondary: '#666666',
  textLight: '#ffffff',
  border: '#e8e0d0',
  tag: '#e8f4ec',
  tagText: '#2d5a3d',
  badgeNew: '#e74c3c',
  badgeSale: '#e67e22',
  badgeBestSeller: '#8e44ad',
};

const TEAS = [
  {
    id: '1',
    name: 'Darjeeling First Flush',
    origin: 'Darjeeling, India',
    type: 'Black Tea',
    emoji: '🫖',
    price: 18.99,
    weight: '50g',
    rating: 4.9,
    reviews: 243,
    badge: 'Best Seller',
    description:
      'The "Champagne of teas." Light, floral, and muscatel in character. Harvested in the spring from the foothills of the Himalayas.',
    tags: ['Floral', 'Light', 'Muscatel'],
    caffeineLevel: 'Medium',
    steepTime: '3–4 min',
    temperature: '85°C / 185°F',
  },
  {
    id: '2',
    name: 'Golden Chamomile Dreams',
    origin: 'Egypt',
    type: 'Herbal Tisane',
    emoji: '🌼',
    price: 12.99,
    weight: '40g',
    rating: 4.8,
    reviews: 187,
    badge: null,
    description:
      'A soothing blend of sun-dried chamomile blossoms, lavender tips, and a touch of honey rooibos. Perfect before bedtime.',
    tags: ['Calming', 'Floral', 'Caffeine-Free'],
    caffeineLevel: 'None',
    steepTime: '5–7 min',
    temperature: '100°C / 212°F',
  },
  {
    id: '3',
    name: 'Dragon Well (Longjing)',
    origin: 'Zhejiang, China',
    type: 'Green Tea',
    emoji: '🌿',
    price: 22.99,
    weight: '50g',
    rating: 4.7,
    reviews: 156,
    badge: 'New',
    description:
      'One of China\'s most prized green teas. Flat, jade-green leaves with a smooth, nutty flavour and fresh vegetal sweetness.',
    tags: ['Nutty', 'Sweet', 'Vegetal'],
    caffeineLevel: 'Low',
    steepTime: '2–3 min',
    temperature: '75°C / 167°F',
  },
  {
    id: '4',
    name: 'Masala Chai Blend',
    origin: 'Assam, India',
    type: 'Spiced Black Tea',
    emoji: '☕',
    price: 14.99,
    weight: '60g',
    rating: 4.9,
    reviews: 312,
    badge: 'Best Seller',
    description:
      'A bold Assam base blended with whole spices — cardamom, cinnamon, ginger, cloves, and black pepper. Best enjoyed with steamed milk.',
    tags: ['Spicy', 'Bold', 'Warming'],
    caffeineLevel: 'High',
    steepTime: '4–5 min',
    temperature: '100°C / 212°F',
  },
  {
    id: '5',
    name: 'Silver Needle White Tea',
    origin: 'Fujian, China',
    type: 'White Tea',
    emoji: '🌸',
    price: 28.99,
    weight: '30g',
    rating: 4.8,
    reviews: 98,
    badge: null,
    description:
      'Made exclusively from tender young buds. Delicate, sweet, and subtly fruity with a silky smooth finish. A true luxury.',
    tags: ['Delicate', 'Sweet', 'Fruity'],
    caffeineLevel: 'Very Low',
    steepTime: '4–5 min',
    temperature: '70°C / 158°F',
  },
  {
    id: '6',
    name: 'Peppermint Refresh',
    origin: 'Oregon, USA',
    type: 'Herbal Tisane',
    emoji: '🌱',
    price: 10.99,
    weight: '35g',
    rating: 4.6,
    reviews: 204,
    badge: 'Sale',
    salePrice: 7.99,
    description:
      'Pure, organically grown peppermint leaves delivering an invigoratingly cool and refreshing brew. Great hot or iced.',
    tags: ['Minty', 'Cool', 'Caffeine-Free'],
    caffeineLevel: 'None',
    steepTime: '5–6 min',
    temperature: '100°C / 212°F',
  },
  {
    id: '7',
    name: 'Yunnan Gold Tips',
    origin: 'Yunnan, China',
    type: 'Black Tea',
    emoji: '✨',
    price: 24.99,
    weight: '50g',
    rating: 4.7,
    reviews: 121,
    badge: null,
    description:
      'Handpicked golden tips from ancient Yunnan tea trees. Malty, smooth, and naturally sweet with no bitterness.',
    tags: ['Malty', 'Smooth', 'Golden'],
    caffeineLevel: 'Medium-High',
    steepTime: '3–4 min',
    temperature: '90°C / 194°F',
  },
  {
    id: '8',
    name: 'Jasmine Pearl Green',
    origin: 'Fujian, China',
    type: 'Green Tea',
    emoji: '💮',
    price: 16.99,
    weight: '45g',
    rating: 4.8,
    reviews: 178,
    badge: null,
    description:
      'Hand-rolled green tea pearls scented with fresh jasmine blossoms over multiple nights. Fragrant, floral, and beautifully balanced.',
    tags: ['Jasmine', 'Floral', 'Balanced'],
    caffeineLevel: 'Low',
    steepTime: '2–3 min',
    temperature: '75°C / 167°F',
  },
];

const CATEGORIES = ['All', 'Black Tea', 'Green Tea', 'White Tea', 'Herbal Tisane', 'Spiced Black Tea'];

function StarRating({ rating }) {
  return (
    <View style={styles.starsRow}>
      {[1, 2, 3, 4, 5].map((star) => (
        <Text key={star} style={[styles.star, star <= Math.round(rating) ? styles.starFilled : styles.starEmpty]}>
          ★
        </Text>
      ))}
      <Text style={styles.ratingText}>{rating.toFixed(1)}</Text>
    </View>
  );
}

function TeaCard({ tea }) {
  const [added, setAdded] = useState(false);

  const handleAdd = () => {
    setAdded(true);
    setTimeout(() => setAdded(false), 1500);
  };

  const displayPrice = tea.salePrice !== undefined ? tea.salePrice : tea.price;
  const isOnSale = tea.salePrice !== undefined;

  return (
    <View style={styles.card}>
      {/* Badge */}
      {tea.badge && (
        <View style={[
          styles.badge,
          tea.badge === 'New' && styles.badgeNew,
          tea.badge === 'Sale' && styles.badgeSale,
          tea.badge === 'Best Seller' && styles.badgeBestSeller,
        ]}>
          <Text style={styles.badgeText}>{tea.badge}</Text>
        </View>
      )}

      {/* Image Placeholder */}
      <View style={styles.cardImagePlaceholder}>
        <Text style={styles.cardEmoji}>{tea.emoji}</Text>
      </View>

      {/* Card Content */}
      <View style={styles.cardContent}>
        <Text style={styles.cardType}>{tea.type}</Text>
        <Text style={styles.cardName}>{tea.name}</Text>
        <Text style={styles.cardOrigin}>📍 {tea.origin}</Text>

        <StarRating rating={tea.rating} />
        <Text style={styles.reviewCount}>({tea.reviews} reviews)</Text>

        <Text style={styles.cardDescription} numberOfLines={3}>{tea.description}</Text>

        {/* Tags */}
        <View style={styles.tagsRow}>
          {tea.tags.map((tag) => (
            <View key={tag} style={styles.tag}>
              <Text style={styles.tagText}>{tag}</Text>
            </View>
          ))}
        </View>

        {/* Brew Info */}
        <View style={styles.brewInfo}>
          <View style={styles.brewItem}>
            <Text style={styles.brewLabel}>⏱ Steep</Text>
            <Text style={styles.brewValue}>{tea.steepTime}</Text>
          </View>
          <View style={styles.brewItem}>
            <Text style={styles.brewLabel}>🌡 Temp</Text>
            <Text style={styles.brewValue}>{tea.temperature}</Text>
          </View>
          <View style={styles.brewItem}>
            <Text style={styles.brewLabel}>⚡ Caffeine</Text>
            <Text style={styles.brewValue}>{tea.caffeineLevel}</Text>
          </View>
        </View>

        {/* Price & Add to Cart */}
        <View style={styles.cardFooter}>
          <View>
            {isOnSale && (
              <Text style={styles.priceOriginal}>${tea.price.toFixed(2)}</Text>
            )}
            <View style={styles.priceRow}>
              <Text style={styles.price}>${displayPrice.toFixed(2)}</Text>
              <Text style={styles.weight}> / {tea.weight}</Text>
            </View>
          </View>
          <TouchableOpacity
            style={[styles.addButton, added && styles.addButtonSuccess]}
            onPress={handleAdd}
          >
            <Text style={styles.addButtonText}>{added ? '✓ Added' : '+ Add'}</Text>
          </TouchableOpacity>
        </View>
      </View>
    </View>
  );
}

export default function ShopScreen() {
  const [activeCategory, setActiveCategory] = useState('All');

  const filteredTeas = activeCategory === 'All'
    ? TEAS
    : TEAS.filter((t) => t.type === activeCategory);

  return (
    <View style={styles.container}>
      {/* Shop Header */}
      <View style={styles.shopHeader}>
        <Text style={styles.shopTitle}>Our Tea Collection</Text>
        <Text style={styles.shopSubtitle}>
          {filteredTeas.length} varieties available
        </Text>
      </View>

      {/* Category Filter */}
      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        style={styles.categoryScroll}
        contentContainerStyle={styles.categoryScrollContent}
      >
        {CATEGORIES.map((cat) => (
          <TouchableOpacity
            key={cat}
            style={[styles.categoryChip, activeCategory === cat && styles.categoryChipActive]}
            onPress={() => setActiveCategory(cat)}
          >
            <Text style={[styles.categoryChipText, activeCategory === cat && styles.categoryChipTextActive]}>
              {cat}
            </Text>
          </TouchableOpacity>
        ))}
      </ScrollView>

      {/* Tea Cards Grid */}
      <FlatList
        data={filteredTeas}
        keyExtractor={(item) => item.id}
        numColumns={2}
        columnWrapperStyle={styles.row}
        contentContainerStyle={styles.listContent}
        renderItem={({ item }) => <TeaCard tea={item} />}
        showsVerticalScrollIndicator={false}
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.background,
  },

  // Shop Header
  shopHeader: {
    backgroundColor: COLORS.primaryDark,
    paddingVertical: 20,
    paddingHorizontal: 20,
  },
  shopTitle: {
    fontSize: 24,
    fontWeight: '800',
    color: COLORS.textLight,
    marginBottom: 4,
  },
  shopSubtitle: {
    fontSize: 13,
    color: COLORS.accent,
    fontWeight: '500',
  },

  // Category Filter
  categoryScroll: {
    backgroundColor: COLORS.surface,
    borderBottomWidth: 1,
    borderBottomColor: COLORS.border,
    maxHeight: 52,
  },
  categoryScrollContent: {
    paddingHorizontal: 12,
    paddingVertical: 10,
    alignItems: 'center',
  },
  categoryChip: {
    paddingHorizontal: 14,
    paddingVertical: 6,
    borderRadius: 20,
    backgroundColor: COLORS.background,
    borderWidth: 1,
    borderColor: COLORS.border,
    marginHorizontal: 4,
  },
  categoryChipActive: {
    backgroundColor: COLORS.primary,
    borderColor: COLORS.primary,
  },
  categoryChipText: {
    fontSize: 13,
    color: COLORS.textSecondary,
    fontWeight: '500',
  },
  categoryChipTextActive: {
    color: COLORS.textLight,
    fontWeight: '700',
  },

  // List
  listContent: {
    paddingHorizontal: 10,
    paddingTop: 14,
    paddingBottom: 24,
  },
  row: {
    justifyContent: 'space-between',
    paddingHorizontal: 2,
  },

  // Tea Card
  card: {
    width: '49%',
    backgroundColor: COLORS.surface,
    borderRadius: 14,
    marginBottom: 14,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.08,
    shadowRadius: 6,
    elevation: 3,
    overflow: 'hidden',
  },
  badge: {
    position: 'absolute',
    top: 10,
    right: 10,
    zIndex: 10,
    paddingHorizontal: 8,
    paddingVertical: 3,
    borderRadius: 10,
    backgroundColor: COLORS.primary,
  },
  badgeNew: {
    backgroundColor: COLORS.badgeNew,
  },
  badgeSale: {
    backgroundColor: COLORS.badgeSale,
  },
  badgeBestSeller: {
    backgroundColor: COLORS.badgeBestSeller,
  },
  badgeText: {
    color: COLORS.textLight,
    fontSize: 10,
    fontWeight: '700',
  },
  cardImagePlaceholder: {
    height: 110,
    backgroundColor: COLORS.tag,
    alignItems: 'center',
    justifyContent: 'center',
  },
  cardEmoji: {
    fontSize: 52,
  },
  cardContent: {
    padding: 12,
  },
  cardType: {
    fontSize: 10,
    fontWeight: '700',
    color: COLORS.primary,
    letterSpacing: 1,
    textTransform: 'uppercase',
    marginBottom: 2,
  },
  cardName: {
    fontSize: 14,
    fontWeight: '700',
    color: COLORS.text,
    marginBottom: 4,
    lineHeight: 18,
  },
  cardOrigin: {
    fontSize: 11,
    color: COLORS.textSecondary,
    marginBottom: 6,
  },

  // Stars
  starsRow: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: 1,
  },
  star: {
    fontSize: 12,
  },
  starFilled: {
    color: '#f39c12',
  },
  starEmpty: {
    color: '#ddd',
  },
  ratingText: {
    fontSize: 11,
    fontWeight: '600',
    color: COLORS.text,
    marginLeft: 3,
  },
  reviewCount: {
    fontSize: 10,
    color: COLORS.textSecondary,
    marginBottom: 6,
  },

  cardDescription: {
    fontSize: 11,
    color: COLORS.textSecondary,
    lineHeight: 16,
    marginBottom: 8,
  },

  // Tags
  tagsRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    marginBottom: 8,
  },
  tag: {
    backgroundColor: COLORS.tag,
    borderRadius: 8,
    paddingHorizontal: 7,
    paddingVertical: 3,
    marginRight: 4,
    marginBottom: 4,
  },
  tagText: {
    fontSize: 10,
    color: COLORS.tagText,
    fontWeight: '600',
  },

  // Brew Info
  brewInfo: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    backgroundColor: COLORS.background,
    borderRadius: 8,
    padding: 8,
    marginBottom: 10,
  },
  brewItem: {
    alignItems: 'center',
    flex: 1,
  },
  brewLabel: {
    fontSize: 9,
    color: COLORS.textSecondary,
    marginBottom: 2,
  },
  brewValue: {
    fontSize: 10,
    fontWeight: '600',
    color: COLORS.text,
    textAlign: 'center',
  },

  // Price & Add to Cart
  cardFooter: {
    flexDirection: 'row',
    alignItems: 'flex-end',
    justifyContent: 'space-between',
  },
  priceOriginal: {
    fontSize: 11,
    color: COLORS.textSecondary,
    textDecorationLine: 'line-through',
  },
  priceRow: {
    flexDirection: 'row',
    alignItems: 'baseline',
  },
  price: {
    fontSize: 18,
    fontWeight: '800',
    color: COLORS.primaryDark,
  },
  weight: {
    fontSize: 11,
    color: COLORS.textSecondary,
  },
  addButton: {
    backgroundColor: COLORS.primary,
    borderRadius: 20,
    paddingVertical: 7,
    paddingHorizontal: 14,
  },
  addButtonSuccess: {
    backgroundColor: COLORS.accent,
  },
  addButtonText: {
    color: COLORS.textLight,
    fontSize: 12,
    fontWeight: '700',
  },
});
