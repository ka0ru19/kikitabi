-- Cities
create table cities (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  country text not null,
  description text not null default '',
  thumbnail_url text not null default '',
  created_at timestamptz not null default now()
);

-- Tours
create table tours (
  id uuid primary key default gen_random_uuid(),
  city_id uuid not null references cities(id) on delete cascade,
  title text not null,
  description text not null default '',
  duration_minutes integer not null default 0,
  spot_count integer not null default 0,
  price_amount integer not null default 0,
  is_free boolean not null default false,
  published_at timestamptz,
  created_at timestamptz not null default now()
);

-- Spots
create table spots (
  id uuid primary key default gen_random_uuid(),
  tour_id uuid not null references tours(id) on delete cascade,
  order_index integer not null default 0,
  title text not null,
  description text not null default '',
  latitude double precision not null default 0,
  longitude double precision not null default 0,
  geofence_radius integer not null default 50,
  audio_url text not null default '',
  audio_duration_seconds integer not null default 0,
  transcript text not null default '',
  created_at timestamptz not null default now()
);

-- User purchases
create table user_purchases (
  user_id uuid not null references auth.users(id) on delete cascade,
  tour_id uuid not null references tours(id) on delete cascade,
  purchased_at timestamptz not null default now(),
  purchase_type text not null check (purchase_type in ('subscription', 'one_time')),
  primary key (user_id, tour_id)
);

-- User downloads
create table user_downloads (
  user_id uuid not null references auth.users(id) on delete cascade,
  tour_id uuid not null references tours(id) on delete cascade,
  downloaded_at timestamptz not null default now(),
  version integer not null default 1,
  primary key (user_id, tour_id)
);

-- Indexes
create index idx_tours_city_id on tours(city_id);
create index idx_spots_tour_id on spots(tour_id);
create index idx_tours_published on tours(published_at) where published_at is not null;

-- RLS
alter table cities enable row level security;
alter table tours enable row level security;
alter table spots enable row level security;
alter table user_purchases enable row level security;
alter table user_downloads enable row level security;

-- Public read for published content
create policy "Public can read cities" on cities for select using (true);
create policy "Public can read published tours" on tours for select using (published_at is not null);
create policy "Public can read spots of published tours" on spots for select
  using (exists (select 1 from tours where tours.id = spots.tour_id and tours.published_at is not null));

-- Users can manage their own data
create policy "Users can read own purchases" on user_purchases for select using (auth.uid() = user_id);
create policy "Users can read own downloads" on user_downloads for select using (auth.uid() = user_id);
create policy "Users can insert own downloads" on user_downloads for insert with check (auth.uid() = user_id);
create policy "Users can update own downloads" on user_downloads for update using (auth.uid() = user_id);
