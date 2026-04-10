import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/config/env.dart';
import '../../../core/services/app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF4EFE6), Color(0xFFE5F0EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            children: [
              Text(
                'Aether AI',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Assistente pessoal multimodal para entender imagens, voz e seu historico de gastos.',
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
              ),
              const SizedBox(height: 20),
              _StatusBanner(isConfigured: Env.isSupabaseConfigured),
              const SizedBox(height: 12),
              ValueListenableBuilder<bool>(
                valueListenable: appState.isOfflineMode,
                builder: (context, isOffline, child) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: SwitchListTile(
                      title: Text(
                        isOffline ? 'Modo Offline (Gemma)' : 'Modo Online (Gemini)',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        isOffline 
                            ? 'Processamento local sem enviar dados para a nuvem.' 
                            : 'Processamento rapido e inteligente via API na nuvem.',
                        style: theme.textTheme.bodySmall,
                      ),
                      value: isOffline,
                      onChanged: (val) {
                        appState.isOfflineMode.value = val;
                      },
                      activeColor: const Color(0xFF1F5C4A),
                      secondary: Icon(
                        isOffline ? Icons.cloud_off_rounded : Icons.cloud_rounded,
                        color: isOffline ? const Color(0xFF1F5C4A) : theme.colorScheme.primary,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Atalhos do MVP',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _QuickActionChip(
                    label: 'Fotografar nota',
                    onTap: () => Navigator.pushNamed(context, '/camera'),
                  ),
                  _QuickActionChip(
                    label: 'Escanear ingredientes',
                    onTap: () => Navigator.pushNamed(context, '/camera'),
                  ),
                  _QuickActionChip(
                    label: 'Perguntar por voz',
                    onTap: () => Navigator.pushNamed(context, '/chat'),
                  ),
                  _QuickActionChip(
                    label: 'Abrir memoria',
                    onTap: () => Navigator.pushNamed(context, '/chat'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Resumo do mes',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        currency.format(842.70),
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Mercado, farmacia e restaurantes consolidados a partir das fotos processadas.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Consultas que o app deve responder',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _QuestionRow(
                        question: 'Quanto gastei esse mes com mercado?',
                      ),
                      const _QuestionRow(
                        question: 'Quanto gastei nisso desde fevereiro?',
                      ),
                      const _QuestionRow(
                        question: 'Me da uma receita com isso aqui.',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Proximas integracoes',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const _IntegrationTile(
                        title: 'Supabase Auth + Profile',
                        subtitle: 'Sessao do usuario e preferencias pessoais.',
                      ),
                      const _IntegrationTile(
                        title: 'Storage de fotos e audio',
                        subtitle: 'Upload organizado por tipo de captura.',
                      ),
                      const _IntegrationTile(
                        title: 'Pipeline de extracao',
                        subtitle: 'Notas fiscais, ingredientes e consultas por voz.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/camera'),
        label: const Text('Nova captura'),
        icon: const Icon(Icons.add_a_photo_outlined),
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.isConfigured});

  final bool isConfigured;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = isConfigured
        ? 'Supabase conectado'
        : 'Supabase ainda nao configurado';
    final subtitle = isConfigured
        ? 'As chaves do projeto foram carregadas com sucesso.'
        : 'Crie um arquivo .env com SUPABASE_URL e SUPABASE_ANON_KEY para ativar login, storage e sincronizacao.';
    final bannerColor = isConfigured
        ? const Color(0xFF1F5C4A)
        : const Color(0xFF8A4B1F);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bannerColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_done_outlined, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _QuestionRow extends StatelessWidget {
  const _QuestionRow({required this.question});

  final String question;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.mic_none_rounded, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(question)),
        ],
      ),
    );
  }
}

class _IntegrationTile extends StatelessWidget {
  const _IntegrationTile({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
