import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import 'adicionar_transacao_page.dart';

class MaisPage extends StatelessWidget {
  const MaisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mais opções')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          const Text(
            'Tudo o que você precisa, sem deixar a tela inicial cheia.',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          _secao('Analisar'),
          _item(
            context,
            icon: Icons.insights_outlined,
            titulo: 'Relatório anual',
            descricao: 'Gráficos, categorias e evolução dos gastos.',
            onTap: () => Navigator.pushNamed(context, AppRoutes.relatorioAnual),
          ),
          const SizedBox(height: 18),
          _secao('Organizar'),
          _item(
            context,
            icon: Icons.table_chart_outlined,
            titulo: 'Modo planilha',
            descricao: 'Visualize todos os lançamentos em formato de tabela.',
            onTap: () => Navigator.pushNamed(context, AppRoutes.planilha),
          ),
          _item(
            context,
            icon: Icons.category_outlined,
            titulo: 'Categorias',
            descricao: 'Crie, edite e organize suas classificações.',
            onTap: () => Navigator.pushNamed(context, AppRoutes.categorias),
          ),
          _item(
            context,
            icon: Icons.tune_rounded,
            titulo: 'Cadastro completo',
            descricao: 'Parcelamentos, despesas fixas e todos os detalhes.',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AdicionarTransacaoPage(),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _secao('Aplicativo'),
          _item(
            context,
            icon: Icons.settings_outlined,
            titulo: 'Configurações',
            descricao: 'Personalize seu perfil e veja onde os dados ficam salvos.',
            onTap: () => Navigator.pushNamed(context, AppRoutes.configuracoes),
          ),
        ],
      ),
    );
  }

  Widget _secao(String titulo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 2),
      child: Text(
        titulo.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required IconData icon,
    required String titulo,
    required String descricao,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: AppColors.accentBlue),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        descricao,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
