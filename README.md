# Aether AI

Aplicativo mobile em Flutter para um assistente pessoal multimodal com foco em:

- leitura de notas fiscais e recibos
- reconhecimento de ingredientes e itens por foto
- consultas em linguagem natural sobre gastos e memoria pessoal
- sincronizacao com Supabase

## Stack inicial

- Flutter para iOS e Android
- Supabase para auth, banco e storage
- estrutura preparada para integrar pipeline de IA depois

## Configuracao local

1. Copie `.env.example` para `.env`
2. Preencha `SUPABASE_URL` e `SUPABASE_ANON_KEY`
3. Rode `flutter pub get`
4. Rode `flutter run`

## Estrutura inicial

- `lib/main.dart`: bootstrap do app
- `lib/app.dart`: shell principal
- `lib/src/core`: configuracoes, tema e servicos
- `lib/src/features/home`: tela inicial do MVP

## Proximo passo natural

- criar auth com Supabase
- montar schema inicial do banco
- adicionar captura de imagem/voz
- ligar o fluxo de upload e processamento
