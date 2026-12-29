import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_config_model.dart';
import '../models/financeiro_model.dart';
import '../models/transacao.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../utils/formatadores.dart';

class HomeDashboardPage extends StatefulWidget {
  final VoidCallback onOpenContas;
  final VoidCallback onOpenHistory;

  const HomeDashboardPage({
    super.key,
    required this.onOpenContas,
    required this.onOpenHistory,
  });

  @override
  State<HomeDashboardPage> createState() => _HomeDashboardPageState();
}

class _HomeDashboardPageState extends State<HomeDashboardPage> {
  DateTime _mesSelecionado = DateTime.now();

  void _mesAnterior() {
    setState(() {
      _mesSelecionado = DateTime(_mesSelecionado.year, _mesSelecionado.month - 1);
    });
  }

  void _proximoMes() {
    setState(() {
      _mesSelecionado = DateTime(_mesSelecionado.year, _mesSelecionado.month + 1);
    });
  }

  Map<String, double> _gastosPorCategoria(List<Transacao> transacoes) {
    final resultado = <String, double>{};

    for (final transacao in transacoes) {
      if (transacao.tipo != 'Gasto') continue;
      resultado[transacao.categoria] =
          (resultado[transacao.categoria] ?? 0) + transacao.valor;
    }

    final ordenado = resultado.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Map.fromEntries(ordenado);
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<FinanceiroModel>();
    final config = context.watch<AppConfigModel>();

    final transacoes = model.getTransacoesDoMes(_mesSelecionado);
    final ganhos = model.totalGanhosDoMes(_mesSelecionado);
    final gastos = model.totalGastosDoMes(_mesSelecionado);
    final saldo = model.saldoDoMesPrevisto(_mesSelecionado);
    final pago = model.totalPagoDoMes(_mesSelecionado);
    final pendenteMes = model.totalPendenteDoMes(_mesSelecionado);
    final pendenteAteMes = model.totalPendenteAteMes(_mesSelecionado);
    final pendencias = model.getPendenciasAteMes(_mesSelecionado);
    final recentes = model.ordenarTransacoes(
      transacoes,
      Ordenacao.dataMaisRecente,
    ).take(5).toList();
    final categorias = _gastosPorCategoria(transacoes);

    return Scaffold(
      appBar: AppBar(
        title: Text(config.saudacao),
        actions: [
          IconButton(
            tooltip: 'Configurações',
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.configuracoes,
            ),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
          children: [
            _buildSeletorMes(),
            const SizedBox(height: 12),
            _buildSaldoDestaque(saldo),
            const SizedBox(height: 10),
            _buildResumoRapido(
              ganhos: ganhos,
              gastos: gastos,
              pago: pago,
              pendente: pendenteMes,
            ),
            const SizedBox(height: 14),
            if (pendencias.isNotEmpty)
              _buildPendencias(model, pendencias, pendenteAteMes)
            else
              _buildStatusDoMes(saldo),
            const SizedBox(height: 18),
            _buildTituloSecao(
              'Movimentações recentes',
              acao: 'Ver histórico',
              onTap: widget.onOpenHistory,
            ),
            const SizedBox(height: 8),
            _buildMovimentacoes(model, recentes),
            if (categorias.isNotEmpty) ...[
              const SizedBox(height: 12),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 4),
                  childrenPadding: EdgeInsets.zero,
                  title: const Text(
                    'Ver gastos por categoria',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  trailing: const Icon(Icons.expand_more_rounded),
                  children: [
                    _buildCategorias(categorias),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.relatorioAnual,
                        ),
                        child: const Text('Abrir relatório completo'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSeletorMes() {
    return Row(
      children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: _mesAnterior,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Expanded(
          child: Text(
            nomeMesAno(_mesSelecionado),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: _proximoMes,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }

  Widget _buildSaldoDestaque(double saldo) {
    final positivo = saldo >= 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF172B45), Color(0xFF101820)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SALDO PREVISTO NO MÊS',
            style: TextStyle(
              color: Color(0xFFB7C7D9),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formatarMoeda(saldo),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: positivo ? AppColors.success : AppColors.danger,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            positivo
                ? 'Esse é o valor estimado depois dos lançamentos do mês.'
                : 'Seus gastos estão acima dos ganhos neste mês.',
            style: const TextStyle(
              color: Color(0xFFB7C7D9),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResumoRapido({
    required double ganhos,
    required double gastos,
    required double pago,
    required double pendente,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _metrica(
                'Entrou',
                ganhos,
                AppColors.success,
                Icons.south_west_rounded,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _metrica(
                'Saiu',
                gastos,
                AppColors.danger,
                Icons.north_east_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _metrica(
                'Já pago',
                pago,
                AppColors.primaryBlue,
                Icons.check_circle_outline_rounded,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _metrica(
                'Falta pagar',
                pendente,
                AppColors.warning,
                Icons.schedule_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _metrica(String titulo, double valor, Color cor, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: cor, size: 17),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    formatarMoeda(valor),
                    style: TextStyle(
                      color: cor,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendencias(
    FinanceiroModel model,
    List<Transacao> pendencias,
    double total,
  ) {
    final principais = pendencias.take(3).toList();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: widget.onOpenContas,
            borderRadius: BorderRadius.circular(12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    color: AppColors.warning,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Contas para resolver',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        pendencias.length.toString() + ' em aberto · ' + formatarMoeda(total),
                        style: const TextStyle(
                          color: AppColors.warning,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Divider(),
          ...principais.map((t) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      t.nome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    formatarMoeda(t.valor),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Checkbox(
                    visualDensity: VisualDensity.compact,
                    value: model.estaPago(t.id),
                    onChanged: (_) => model.marcarComoPago(t.id),
                  ),
                ],
              ),
            );
          }),
          if (pendencias.length > principais.length)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onOpenContas,
                child: const Text('Ver todas as contas'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusDoMes(double saldo) {
    final positivo = saldo >= 0;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(
            positivo ? Icons.check_circle_outline : Icons.warning_amber_rounded,
            color: positivo ? AppColors.success : AppColors.danger,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              positivo
                  ? 'Nenhuma conta em aberto até este mês.'
                  : 'Atenção: os gastos ultrapassaram os ganhos.',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTituloSecao(
    String titulo, {
    required String acao,
    required VoidCallback onTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            titulo,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(acao),
        ),
      ],
    );
  }

  Widget _buildMovimentacoes(
    FinanceiroModel model,
    List<Transacao> transacoes,
  ) {
    if (transacoes.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: const Text(
          'Nenhuma movimentação neste mês.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: transacoes.map((t) {
          final gasto = t.tipo == 'Gasto';
          final pago = gasto && model.estaPago(t.id);
          final cor = gasto ? AppColors.danger : AppColors.success;

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: cor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    gasto ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                    color: cor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.nome,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        t.categoria + ' · ' + t.data.day.toString().padLeft(2, '0') + '/' + t.data.month.toString().padLeft(2, '0') + (pago ? ' · Pago' : ''),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  (gasto ? '- ' : '+ ') + formatarMoeda(t.valor),
                  style: TextStyle(
                    color: pago ? AppColors.primaryBlue : cor,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategorias(Map<String, double> categorias) {
    final principais = categorias.entries.take(3).toList();
    final maior = principais.isEmpty ? 0.0 : principais.first.value;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: principais.map((entry) {
          final percentual = maior <= 0 ? 0.0 : entry.value / maior;

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      formatarMoeda(entry.value),
                      style: const TextStyle(
                        color: AppColors.danger,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: percentual,
                    minHeight: 6,
                    backgroundColor: AppColors.surfaceSoft,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.danger),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
