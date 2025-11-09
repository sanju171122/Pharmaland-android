#!/bin/bash

echo "Creating Pharmland Mobile App - Complete Structure..."

cd /home/claude/pharmland-mobile

# Create Firebase configuration
mkdir -p src/config
cat > src/config/firebase.js << 'EOF'
import { initializeApp } from 'firebase/app';
import { getAuth, initializeAuth, getReactNativePersistence } from 'firebase/auth';
import { getFirestore } from 'firebase/firestore';
import AsyncStorage from '@react-native-async-storage/async-storage';

// Replace with your Firebase configuration
const firebaseConfig = {
  apiKey: "YOUR_API_KEY",
  authDomain: "YOUR_AUTH_DOMAIN",
  projectId: "YOUR_PROJECT_ID",
  storageBucket: "YOUR_STORAGE_BUCKET",
  messagingSenderId: "YOUR_MESSAGING_SENDER_ID",
  appId: "YOUR_APP_ID"
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);

// Initialize Auth with AsyncStorage persistence
const auth = initializeAuth(app, {
  persistence: getReactNativePersistence(AsyncStorage)
});

// Initialize Firestore
const db = getFirestore(app);

export { auth, db };
EOF

# Create Auth Context
mkdir -p src/context
cat > src/context/AuthContext.tsx << 'EOF'
import React, { createContext, useState, useContext, useEffect } from 'react';
import { onAuthStateChanged } from 'firebase/auth';
import { doc, getDoc } from 'firebase/firestore';
import { auth, db } from '../config/firebase';
import AsyncStorage from '@react-native-async-storage/async-storage';

interface AuthContextType {
  user: any;
  userRole: string | null;
  userProfile: any;
  loading: boolean;
  updateUserProfile: (profile: any) => Promise<void>;
}

const AuthContext = createContext<AuthContextType>({
  user: null,
  userRole: null,
  userProfile: null,
  loading: true,
  updateUserProfile: async () => {},
});

export const useAuth = () => useContext(AuthContext);

export const AuthProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<any>(null);
  const [userRole, setUserRole] = useState<string | null>(null);
  const [userProfile, setUserProfile] = useState<any>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const unsubscribe = onAuthStateChanged(auth, async (user) => {
      if (user) {
        setUser(user);
        
        try {
          const userDoc = await getDoc(doc(db, 'users', user.uid));
          if (userDoc.exists()) {
            const userData = userDoc.data();
            setUserRole(userData.role);
            setUserProfile(userData.profile || {});
            
            await AsyncStorage.setItem('userRole', userData.role);
            await AsyncStorage.setItem('userProfile', JSON.stringify(userData.profile || {}));
          }
        } catch (error) {
          console.error('Error fetching user data:', error);
        }
      } else {
        setUser(null);
        setUserRole(null);
        setUserProfile(null);
        
        await AsyncStorage.removeItem('userRole');
        await AsyncStorage.removeItem('userProfile');
      }
      setLoading(false);
    });

    return unsubscribe;
  }, []);

  const updateUserProfile = async (profileData: any) => {
    setUserProfile(profileData);
    await AsyncStorage.setItem('userProfile', JSON.stringify(profileData));
  };

  const value = {
    user,
    userRole,
    userProfile,
    loading,
    updateUserProfile
  };

  return (
    <AuthContext.Provider value={value}>
      {children}
    </AuthContext.Provider>
  );
};
EOF

echo "✓ Core configuration and context created"

# Create Types
mkdir -p src/types
cat > src/types/index.ts << 'EOF'
export interface User {
  uid: string;
  email: string;
  role: 'Pharmacist' | 'Administrator';
  active: boolean;
  createdAt: string;
  profile: UserProfile;
}

export interface UserProfile {
  name?: string;
  phone?: string;
  dob?: string;
  gender?: string;
  cityId?: string;
  instituteId?: string;
  education?: string;
  practiceType?: string;
  license?: string;
  experienceYears?: number;
  specialization?: string;
  photoUrl?: string;
}

export interface Intervention {
  id?: string;
  userId: string;
  interventionType: string;
  medications: string[];
  problem: string;
  skills: string[];
  riskLevel: 'Low' | 'Medium' | 'High';
  outcome: 'Pending' | 'Accepted' | 'Rejected';
  createdAt: string;
}

export interface Favorite {
  id?: string;
  userId: string;
  name: string;
  description?: string;
  interventionType: string;
  medications: string[];
  problem: string;
  skills: string[];
  riskLevel: 'Low' | 'Medium' | 'High';
  outcome: 'Pending' | 'Accepted' | 'Rejected';
}

export interface ReferenceData {
  id: string;
  name: string;
  active?: boolean;
}
EOF

echo "✓ TypeScript types created"

# Create utility functions
mkdir -p src/utils
cat > src/utils/colors.ts << 'EOF'
export const Colors = {
  primary: '#10B981',
  primaryDark: '#059669',
  secondary: '#3B82F6',
  danger: '#EF4444',
  warning: '#F59E0B',
  success: '#10B981',
  gray: {
    50: '#F9FAFB',
    100: '#F3F4F6',
    200: '#E5E7EB',
    300: '#D1D5DB',
    400: '#9CA3AF',
    500: '#6B7280',
    600: '#4B5563',
    700: '#374151',
    800: '#1F2937',
    900: '#111827',
  }
};
EOF

cat > src/utils/helpers.ts << 'EOF'
import { format } from 'date-fns';

export const formatDate = (date: string | Date) => {
  if (!date) return 'N/A';
  return format(new Date(date), 'MMM dd, yyyy');
};

export const getRiskColor = (risk: string) => {
  switch(risk) {
    case 'High': return '#EF4444';
    case 'Medium': return '#F59E0B';
    case 'Low': return '#10B981';
    default: return '#6B7280';
  }
};

export const getOutcomeColor = (outcome: string) => {
  switch(outcome) {
    case 'Accepted': return '#10B981';
    case 'Rejected': return '#EF4444';
    case 'Pending': return '#F59E0B';
    default: return '#6B7280';
  }
};

export const calculateScore = (total: number, accepted: number) => {
  if (total === 0) return 0;
  const acceptanceRate = (accepted / total) * 100;
  return (total * 0.3) + (acceptanceRate * 0.7);
};
EOF

echo "✓ Utility functions created"

# Create reusable components
mkdir -p src/components/common
cat > src/components/common/LoadingScreen.tsx << 'EOF'
import React from 'react';
import { View, ActivityIndicator, StyleSheet } from 'react-native';
import { Colors } from '../../utils/colors';

export default function LoadingScreen() {
  return (
    <View style={styles.container}>
      <ActivityIndicator size="large" color={Colors.primary} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: Colors.gray[50],
  },
});
EOF

cat > src/components/common/StatCard.tsx << 'EOF'
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '../../utils/colors';

interface StatCardProps {
  icon: string;
  value: string | number;
  label: string;
  color?: string;
}

export default function StatCard({ icon, value, label, color = Colors.primary }: StatCardProps) {
  return (
    <View style={styles.container}>
      <Ionicons name={icon as any} size={24} color={color} />
      <Text style={styles.value}>{value}</Text>
      <Text style={styles.label}>{label}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    backgroundColor: 'white',
    padding: 16,
    borderRadius: 12,
    alignItems: 'center',
    flex: 1,
    marginHorizontal: 4,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.05,
    shadowRadius: 3.84,
    elevation: 2,
  },
  value: {
    fontSize: 24,
    fontWeight: 'bold',
    color: Colors.gray[900],
    marginVertical: 8,
  },
  label: {
    fontSize: 12,
    color: Colors.gray[500],
    textAlign: 'center',
  },
});
EOF

cat > src/components/common/EmptyState.tsx << 'EOF'
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '../../utils/colors';

interface EmptyStateProps {
  icon: string;
  title: string;
  subtitle?: string;
}

export default function EmptyState({ icon, title, subtitle }: EmptyStateProps) {
  return (
    <View style={styles.container}>
      <Ionicons name={icon as any} size={64} color={Colors.gray[200]} />
      <Text style={styles.title}>{title}</Text>
      {subtitle && <Text style={styles.subtitle}>{subtitle}</Text>}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    paddingVertical: 80,
  },
  title: {
    fontSize: 18,
    fontWeight: '600',
    color: Colors.gray[700],
    marginTop: 16,
  },
  subtitle: {
    fontSize: 14,
    color: Colors.gray[500],
    marginTop: 4,
    textAlign: 'center',
  },
});
EOF

echo "✓ Common components created"

# Create Navigation files
cat > src/navigation/PharmacistNavigator.tsx << 'EOF'
import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createStackNavigator } from '@react-navigation/stack';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '../utils/colors';

// Import screens (will be created next)
import DashboardScreen from '../screens/pharmacist/DashboardScreen';
import InterventionsScreen from '../screens/pharmacist/InterventionsScreen';
import NewInterventionScreen from '../screens/pharmacist/NewInterventionScreen';
import AnalyticsScreen from '../screens/pharmacist/AnalyticsScreen';
import FavoritesScreen from '../screens/pharmacist/FavoritesScreen';
import LeaderboardScreen from '../screens/pharmacist/LeaderboardScreen';
import ProfileScreen from '../screens/pharmacist/ProfileScreen';

const Tab = createBottomTabNavigator();
const Stack = createStackNavigator();

function InterventionsStack() {
  return (
    <Stack.Navigator>
      <Stack.Screen 
        name="InterventionsList" 
        component={InterventionsScreen}
        options={{ 
          title: 'My Interventions',
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
      <Stack.Screen 
        name="NewIntervention" 
        component={NewInterventionScreen}
        options={{ 
          title: 'New Intervention',
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
    </Stack.Navigator>
  );
}

export default function PharmacistNavigator() {
  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        tabBarIcon: ({ focused, color, size }) => {
          let iconName: string = 'home';

          switch (route.name) {
            case 'Dashboard':
              iconName = focused ? 'home' : 'home-outline';
              break;
            case 'Interventions':
              iconName = focused ? 'medical' : 'medical-outline';
              break;
            case 'Analytics':
              iconName = focused ? 'bar-chart' : 'bar-chart-outline';
              break;
            case 'Favorites':
              iconName = focused ? 'heart' : 'heart-outline';
              break;
            case 'Profile':
              iconName = focused ? 'person' : 'person-outline';
              break;
          }

          return <Ionicons name={iconName as any} size={size} color={color} />;
        },
        tabBarActiveTintColor: Colors.primary,
        tabBarInactiveTintColor: 'gray',
        tabBarStyle: {
          paddingBottom: 5,
          paddingTop: 5,
          height: 60,
        },
      })}
    >
      <Tab.Screen 
        name="Dashboard" 
        component={DashboardScreen}
        options={{
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
      <Tab.Screen 
        name="Interventions" 
        component={InterventionsStack}
        options={{ headerShown: false }}
      />
      <Tab.Screen 
        name="Analytics" 
        component={AnalyticsScreen}
        options={{
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
      <Tab.Screen 
        name="Favorites" 
        component={FavoritesScreen}
        options={{
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
      <Tab.Screen 
        name="Profile" 
        component={ProfileScreen}
        options={{
          headerStyle: { backgroundColor: Colors.primary },
          headerTintColor: 'white'
        }}
      />
    </Tab.Navigator>
  );
}
EOF

cat > src/navigation/AdminNavigator.tsx << 'EOF'
import React from 'react';
import { createDrawerNavigator } from '@react-navigation/drawer';
import { Ionicons } from '@expo/vector-icons';
import { TouchableOpacity } from 'react-native';
import { signOut } from 'firebase/auth';
import { auth } from '../config/firebase';
import { Colors } from '../utils/colors';

// Import admin screens (will be created next)
import AdminDashboard from '../screens/admin/AdminDashboard';
import UserManagement from '../screens/admin/UserManagement';
import ReferenceData from '../screens/admin/ReferenceData';
import AllInterventions from '../screens/admin/AllInterventions';
import SystemAnalytics from '../screens/admin/SystemAnalytics';
import AdminLeaderboard from '../screens/admin/AdminLeaderboard';
import AdminProfile from '../screens/admin/AdminProfile';

const Drawer = createDrawerNavigator();

const LogoutButton = () => (
  <TouchableOpacity 
    onPress={() => signOut(auth)}
    style={{ marginRight: 15 }}
  >
    <Ionicons name="log-out-outline" size={24} color="white" />
  </TouchableOpacity>
);

export default function AdminNavigator() {
  return (
    <Drawer.Navigator
      screenOptions={{
        headerStyle: { backgroundColor: Colors.primary },
        headerTintColor: 'white',
        drawerActiveTintColor: Colors.primary,
        drawerInactiveTintColor: 'gray',
        headerRight: () => <LogoutButton />,
        drawerStyle: {
          backgroundColor: Colors.gray[50],
          width: 280,
        },
      }}
    >
      <Drawer.Screen 
        name="Dashboard" 
        component={AdminDashboard}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'speedometer' : 'speedometer-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="User Management" 
        component={UserManagement}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'people' : 'people-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="Reference Data" 
        component={ReferenceData}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'list' : 'list-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="All Interventions" 
        component={AllInterventions}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'medical' : 'medical-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="System Analytics" 
        component={SystemAnalytics}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'analytics' : 'analytics-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="Leaderboard" 
        component={AdminLeaderboard}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'trophy' : 'trophy-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
      <Drawer.Screen 
        name="My Profile" 
        component={AdminProfile}
        options={{
          drawerIcon: ({ focused, size }) => (
            <Ionicons 
              name={focused ? 'person' : 'person-outline'} 
              size={size} 
              color={focused ? Colors.primary : 'gray'} 
            />
          ),
        }}
      />
    </Drawer.Navigator>
  );
}
EOF

echo "✓ Navigation setup complete"
echo "Mobile app structure creation complete!"
echo "Total files created: Core files and structure"
