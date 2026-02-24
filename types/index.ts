export interface City {
  id: string;
  name: string;
  country: string;
  description: string;
  thumbnail_url: string;
}

export interface Tour {
  id: string;
  city_id: string;
  title: string;
  description: string;
  duration_minutes: number;
  spot_count: number;
  price_amount: number;
  is_free: boolean;
  published_at: string | null;
}

export interface Spot {
  id: string;
  tour_id: string;
  order_index: number;
  title: string;
  description: string;
  latitude: number;
  longitude: number;
  geofence_radius: number;
  audio_url: string;
  audio_duration_seconds: number;
  transcript: string;
}

export interface UserPurchase {
  user_id: string;
  tour_id: string;
  purchased_at: string;
  purchase_type: 'subscription' | 'one_time';
}

export interface UserDownload {
  user_id: string;
  tour_id: string;
  downloaded_at: string;
  version: number;
}
