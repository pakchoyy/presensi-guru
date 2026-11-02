-- PRO: admin bisa mematikan validasi lokasi (cek GPS/radius). Default menyala.
-- Saat mati, aplikasi & api/clockin tidak mengirim lokasi, sehingga trigger 00312
-- tidak menghitung jarak dan status tidak pernah FAR (tidak perlu ubah trigger).
ALTER TABLE public.cloud_guru_sekolah ADD COLUMN IF NOT EXISTS validasi_lokasi boolean NOT NULL DEFAULT true;
NOTIFY pgrst, 'reload schema';
