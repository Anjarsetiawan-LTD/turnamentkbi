# KBI CUP 2026 — Tournament Web App (Vercel + Supabase)

## Langkah 1: Setup Database Supabase
1. Buka proyek Anda di https://supabase.com/dashboard
2. Masuk ke menu **SQL Editor** -> **New Query**
3. Salin seluruh isi file `supabase_schema.sql` dan klik **Run**.
4. Buka menu **Project Settings** -> **API**, lalu salin:
   - **Project URL**
   - **anon public key**

## Langkah 2: Hubungkan Kredensial
- Anda dapat mengisi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` langsung di bagian atas `<script>` pada file `index.html`, **ATAU**
- Setelah deploy ke Vercel, buka aplikasi -> klik 3x logo **KBI CUP 2026** (atau ikon gembok di footer) -> login panitia -> buka tab **3. Koneksi Supabase & SQL Schema** dan tempel URL + Anon Key Anda.

## Langkah 3: Deploy ke Vercel
1. Ekstrak file ZIP ini ke dalam satu folder.
2. Push folder ke GitHub/GitLab, atau jalankan perintah CLI:
   ```bash
   npx vercel --prod
   ```
3. Aplikasi KBI CUP 2026 langsung online dan tersinkronisasi real-time dengan Supabase!
