-- Configuração de Storage (Buckets) para o AetherAI

-- Bucket para imagens de notas fiscais
INSERT INTO storage.buckets (id, name, public) VALUES ('receipt-images', 'receipt-images', false) ON CONFLICT DO NOTHING;

-- Bucket para imagens de ingredientes / alimentos
INSERT INTO storage.buckets (id, name, public) VALUES ('ingredient-images', 'ingredient-images', false) ON CONFLICT DO NOTHING;

-- Bucket para áudios do usuário e possivelmente síntese de voz devolvida
INSERT INTO storage.buckets (id, name, public) VALUES ('audio-uploads', 'audio-uploads', false) ON CONFLICT DO NOTHING;

-- Row Level Security (RLS) para Storage
-- 1. Receipt Images Policies
CREATE POLICY "Users can upload their own receipts" ON storage.objects FOR INSERT WITH CHECK (
  bucket_id = 'receipt-images' AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can read their own receipts" ON storage.objects FOR SELECT USING (
  bucket_id = 'receipt-images' AND auth.uid()::text = (storage.foldername(name))[1]
);

-- 2. Ingredient Images Policies
CREATE POLICY "Users can upload their own ingredients" ON storage.objects FOR INSERT WITH CHECK (
  bucket_id = 'ingredient-images' AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can read their own ingredients" ON storage.objects FOR SELECT USING (
  bucket_id = 'ingredient-images' AND auth.uid()::text = (storage.foldername(name))[1]
);

-- 3. Audio Uploads Policies
CREATE POLICY "Users can upload their own audio" ON storage.objects FOR INSERT WITH CHECK (
  bucket_id = 'audio-uploads' AND auth.uid()::text = (storage.foldername(name))[1]
);

CREATE POLICY "Users can read their own audio" ON storage.objects FOR SELECT USING (
  bucket_id = 'audio-uploads' AND auth.uid()::text = (storage.foldername(name))[1]
);
