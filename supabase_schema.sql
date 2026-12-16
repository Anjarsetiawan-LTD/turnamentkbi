-- Jalankan skrip ini di SQL Editor Supabase Anda
CREATE TABLE IF NOT EXISTS public.kbi_users (
  id SERIAL PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'Admin',
  nama_lengkap TEXT NOT NULL
);

INSERT INTO public.kbi_users (username, password, role, nama_lengkap)
VALUES
  ('admin', 'KangAI', 'Admin', 'Administrator KBI CUP'),
  ('operator', 'KangAI', 'Operator', 'Operator Pertandingan')
ON CONFLICT (username) DO NOTHING;

CREATE TABLE IF NOT EXISTS public.kbi_teams (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL DEFAULT '',
  group_name TEXT NOT NULL DEFAULT 'Belum Diundi',
  color TEXT NOT NULL DEFAULT '#10B981',
  sort_order INT NOT NULL DEFAULT 1
);

INSERT INTO public.kbi_teams (id, name, group_name, color, sort_order) VALUES
  ('T01', '', 'Belum Diundi', '#10B981', 1),
  ('T02', '', 'Belum Diundi', '#3B82F6', 2),
  ('T03', '', 'Belum Diundi', '#F59E0B', 3),
  ('T04', '', 'Belum Diundi', '#EF4444', 4),
  ('T05', '', 'Belum Diundi', '#8B5CF6', 5),
  ('T06', '', 'Belum Diundi', '#06B6D4', 6),
  ('T07', '', 'Belum Diundi', '#EC4899', 7),
  ('T08', '', 'Belum Diundi', '#F97316', 8)
ON CONFLICT (id) DO NOTHING;

CREATE TABLE IF NOT EXISTS public.kbi_matches (
  id TEXT PRIMARY KEY,
  phase TEXT NOT NULL,
  match_date TEXT NOT NULL,
  match_time TEXT NOT NULL,
  venue TEXT NOT NULL,
  home_team TEXT NOT NULL,
  away_team TEXT NOT NULL,
  score_home INT NOT NULL DEFAULT 0,
  score_away INT NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'Scheduled'
);

CREATE TABLE IF NOT EXISTS public.kbi_incidents (
  id TEXT PRIMARY KEY,
  match_id TEXT NOT NULL,
  team TEXT NOT NULL,
  player TEXT NOT NULL,
  jersey_number INT NOT NULL DEFAULT 1,
  incident_type TEXT NOT NULL,
  minute INT NOT NULL DEFAULT 1,
  note TEXT NOT NULL DEFAULT ''
);

-- Aktifkan RLS & Kebijakan Akses Publik/Aplikasi
ALTER TABLE public.kbi_users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kbi_teams ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kbi_matches ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kbi_incidents ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow all kbi_users" ON public.kbi_users;
CREATE POLICY "Allow all kbi_users" ON public.kbi_users FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all kbi_teams" ON public.kbi_teams;
CREATE POLICY "Allow all kbi_teams" ON public.kbi_teams FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all kbi_matches" ON public.kbi_matches;
CREATE POLICY "Allow all kbi_matches" ON public.kbi_matches FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all kbi_incidents" ON public.kbi_incidents;
CREATE POLICY "Allow all kbi_incidents" ON public.kbi_incidents FOR ALL USING (true) WITH CHECK (true);