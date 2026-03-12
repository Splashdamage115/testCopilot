import React from 'react';
import { StatusBar } from 'expo-status-bar';
import { NavigationContainer } from '@react-navigation/native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { Text } from 'react-native';

import LandingScreen from './screens/LandingScreen';
import ShopScreen from './screens/ShopScreen';

const Tab = createBottomTabNavigator();

export default function App() {
  return (
    <NavigationContainer>
      <StatusBar style="light" />
      <Tab.Navigator
        screenOptions={({ route }) => ({
          tabBarIcon: ({ focused }) => {
            const icons = { Home: '🏡', Shop: '🛒' };
            return (
              <Text style={{ fontSize: focused ? 22 : 18 }}>
                {icons[route.name]}
              </Text>
            );
          },
          tabBarActiveTintColor: '#4a7c59',
          tabBarInactiveTintColor: '#888',
          tabBarStyle: {
            backgroundColor: '#ffffff',
            borderTopWidth: 1,
            borderTopColor: '#e8e0d0',
            paddingBottom: 6,
            paddingTop: 4,
            height: 62,
          },
          tabBarLabelStyle: {
            fontSize: 12,
            fontWeight: '600',
          },
          headerStyle: {
            backgroundColor: '#2d5a3d',
          },
          headerTintColor: '#ffffff',
          headerTitleStyle: {
            fontWeight: '700',
            fontSize: 18,
          },
        })}
      >
        <Tab.Screen
          name="Home"
          component={LandingScreen}
          options={{ title: '🍵 Serenity Leaf', headerTitle: '🍵 Serenity Leaf' }}
        />
        <Tab.Screen
          name="Shop"
          component={ShopScreen}
          options={{ title: 'Shop', headerTitle: '☕ Our Teas' }}
        />
      </Tab.Navigator>
    </NavigationContainer>
  );
}
