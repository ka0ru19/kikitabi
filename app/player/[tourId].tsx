import { StyleSheet } from 'react-native';
import { useLocalSearchParams } from 'expo-router';

import { Text, View } from '@/components/Themed';

export default function PlayerScreen() {
  const { tourId } = useLocalSearchParams<{ tourId: string }>();

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Audio Player</Text>
      <Text>Tour ID: {tourId}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  title: {
    fontSize: 20,
    fontWeight: 'bold',
    marginBottom: 8,
  },
});
