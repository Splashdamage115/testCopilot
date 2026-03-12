import React from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  Image,
} from 'react-native';

export default function LandingScreen({ navigation }) {
  return (
    <ScrollView style={styles.container} contentContainerStyle={styles.contentContainer}>
      {/* Hero Section */}
      <View style={styles.hero}>
        <View style={styles.heroImagePlaceholder}>
          <Text style={styles.heroImageText}>🍵</Text>
        </View>
        <Text style={styles.heroTitle}>Serenity Leaf</Text>
        <Text style={styles.heroSubtitle}>Premium Teas, Naturally Crafted</Text>
        <Text style={styles.heroTagline}>
          Discover the world's finest teas — harvested with care, brewed with love.
        </Text>
        <TouchableOpacity
          style={styles.ctaButton}
          onPress={() => navigation.navigate('Shop')}
        >
          <Text style={styles.ctaButtonText}>Shop Now</Text>
        </TouchableOpacity>
      </View>

      {/* About Section */}
      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Our Story</Text>
        <Text style={styles.sectionText}>
          Founded in 2010, Serenity Leaf has been dedicated to sourcing the highest quality
          teas from the world's most renowned tea gardens. From the misty hills of Darjeeling
          to the lush valleys of Yunnan, every leaf tells a story.
        </Text>
      </View>

      {/* Features Section */}
      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Why Choose Us</Text>
        <View style={styles.featuresGrid}>
          <View style={styles.featureCard}>
            <Text style={styles.featureIcon}>🌿</Text>
            <Text style={styles.featureTitle}>100% Organic</Text>
            <Text style={styles.featureText}>All our teas are certified organic and sustainably sourced.</Text>
          </View>
          <View style={styles.featureCard}>
            <Text style={styles.featureIcon}>✈️</Text>
            <Text style={styles.featureTitle}>Direct Trade</Text>
            <Text style={styles.featureText}>We work directly with farmers to ensure fair prices and quality.</Text>
          </View>
          <View style={styles.featureCard}>
            <Text style={styles.featureIcon}>📦</Text>
            <Text style={styles.featureTitle}>Free Shipping</Text>
            <Text style={styles.featureText}>Enjoy free shipping on all orders over $30.</Text>
          </View>
          <View style={styles.featureCard}>
            <Text style={styles.featureIcon}>⭐</Text>
            <Text style={styles.featureTitle}>Award Winning</Text>
            <Text style={styles.featureText}>Recognized as one of the top tea brands in North America.</Text>
          </View>
        </View>
      </View>

      {/* Testimonials Section */}
      <View style={styles.section}>
        <Text style={styles.sectionTitle}>What Our Customers Say</Text>
        <View style={styles.testimonialCard}>
          <Text style={styles.testimonialText}>
            "Serenity Leaf changed the way I start my mornings. The Golden Chamomile is
            absolutely divine — I've never tasted anything so calming."
          </Text>
          <Text style={styles.testimonialAuthor}>— Sarah M., New York</Text>
        </View>
        <View style={styles.testimonialCard}>
          <Text style={styles.testimonialText}>
            "The quality is unmatched. I've tried teas from all over the world, and
            Serenity Leaf's Darjeeling First Flush is simply the best."
          </Text>
          <Text style={styles.testimonialAuthor}>— James T., London</Text>
        </View>
      </View>

      {/* CTA Banner */}
      <View style={styles.ctaBanner}>
        <Text style={styles.ctaBannerTitle}>Ready to Find Your Perfect Cup?</Text>
        <Text style={styles.ctaBannerText}>
          Browse our full collection of premium teas and find your new favourite.
        </Text>
        <TouchableOpacity
          style={styles.ctaButtonOutline}
          onPress={() => navigation.navigate('Shop')}
        >
          <Text style={styles.ctaButtonOutlineText}>Explore the Shop →</Text>
        </TouchableOpacity>
      </View>

      {/* Footer */}
      <View style={styles.footer}>
        <Text style={styles.footerLogo}>🍵 Serenity Leaf</Text>
        <Text style={styles.footerText}>© 2025 Serenity Leaf Tea Co. All rights reserved.</Text>
        <Text style={styles.footerText}>hello@serenityleaf.com  |  1-800-555-TEA1</Text>
      </View>
    </ScrollView>
  );
}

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
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  contentContainer: {
    paddingBottom: 0,
  },

  // Hero
  hero: {
    backgroundColor: COLORS.primaryDark,
    alignItems: 'center',
    paddingVertical: 60,
    paddingHorizontal: 24,
  },
  heroImagePlaceholder: {
    width: 120,
    height: 120,
    borderRadius: 60,
    backgroundColor: 'rgba(255,255,255,0.15)',
    alignItems: 'center',
    justifyContent: 'center',
    marginBottom: 24,
  },
  heroImageText: {
    fontSize: 60,
  },
  heroTitle: {
    fontSize: 40,
    fontWeight: '800',
    color: COLORS.textLight,
    letterSpacing: 1,
    marginBottom: 6,
  },
  heroSubtitle: {
    fontSize: 16,
    color: COLORS.accent,
    fontWeight: '600',
    letterSpacing: 2,
    marginBottom: 16,
    textTransform: 'uppercase',
  },
  heroTagline: {
    fontSize: 15,
    color: 'rgba(255,255,255,0.8)',
    textAlign: 'center',
    lineHeight: 22,
    marginBottom: 32,
    maxWidth: 320,
  },
  ctaButton: {
    backgroundColor: COLORS.accent,
    paddingVertical: 14,
    paddingHorizontal: 36,
    borderRadius: 30,
  },
  ctaButtonText: {
    color: COLORS.primaryDark,
    fontSize: 16,
    fontWeight: '700',
    letterSpacing: 0.5,
  },

  // Sections
  section: {
    paddingVertical: 40,
    paddingHorizontal: 24,
    backgroundColor: COLORS.surface,
    borderBottomWidth: 1,
    borderBottomColor: COLORS.border,
  },
  sectionTitle: {
    fontSize: 26,
    fontWeight: '700',
    color: COLORS.primaryDark,
    marginBottom: 16,
    textAlign: 'center',
  },
  sectionText: {
    fontSize: 15,
    color: COLORS.textSecondary,
    lineHeight: 24,
    textAlign: 'center',
  },

  // Features
  featuresGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    justifyContent: 'space-between',
    marginTop: 8,
  },
  featureCard: {
    width: '48%',
    backgroundColor: COLORS.background,
    borderRadius: 12,
    padding: 16,
    alignItems: 'center',
    marginBottom: 12,
    borderWidth: 1,
    borderColor: COLORS.border,
  },
  featureIcon: {
    fontSize: 32,
    marginBottom: 8,
  },
  featureTitle: {
    fontSize: 14,
    fontWeight: '700',
    color: COLORS.primaryDark,
    marginBottom: 6,
    textAlign: 'center',
  },
  featureText: {
    fontSize: 12,
    color: COLORS.textSecondary,
    textAlign: 'center',
    lineHeight: 18,
  },

  // Testimonials
  testimonialCard: {
    backgroundColor: COLORS.background,
    borderRadius: 12,
    padding: 20,
    marginBottom: 12,
    borderLeftWidth: 4,
    borderLeftColor: COLORS.primary,
  },
  testimonialText: {
    fontSize: 14,
    color: COLORS.text,
    lineHeight: 22,
    fontStyle: 'italic',
    marginBottom: 10,
  },
  testimonialAuthor: {
    fontSize: 13,
    fontWeight: '600',
    color: COLORS.primary,
  },

  // CTA Banner
  ctaBanner: {
    backgroundColor: COLORS.primary,
    alignItems: 'center',
    paddingVertical: 40,
    paddingHorizontal: 24,
  },
  ctaBannerTitle: {
    fontSize: 22,
    fontWeight: '700',
    color: COLORS.textLight,
    textAlign: 'center',
    marginBottom: 10,
  },
  ctaBannerText: {
    fontSize: 14,
    color: 'rgba(255,255,255,0.85)',
    textAlign: 'center',
    marginBottom: 24,
    lineHeight: 20,
  },
  ctaButtonOutline: {
    borderWidth: 2,
    borderColor: COLORS.accent,
    paddingVertical: 12,
    paddingHorizontal: 32,
    borderRadius: 30,
  },
  ctaButtonOutlineText: {
    color: COLORS.accent,
    fontSize: 15,
    fontWeight: '700',
  },

  // Footer
  footer: {
    backgroundColor: COLORS.primaryDark,
    alignItems: 'center',
    paddingVertical: 28,
    paddingHorizontal: 24,
  },
  footerLogo: {
    fontSize: 20,
    fontWeight: '700',
    color: COLORS.textLight,
    marginBottom: 8,
  },
  footerText: {
    fontSize: 12,
    color: 'rgba(255,255,255,0.6)',
    marginBottom: 4,
    textAlign: 'center',
  },
});
