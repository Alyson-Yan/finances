import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/cadastro_rapido_sheet.dart';
import 'adicionar_transacao_page.dart';
import 'home_dashboard_page.dart';
import 'lancamentos_page.dart';
import 'mais_page.dart';
import 'pendencias_page.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;

  const MainShell({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex == 2 ? 0 : widget.initialIndex;
  }

  int get _pageIndex {
    switch (_selectedIndex) {
      case 1:
        return 1;
      case 3:
        return 2;
      case 4:
        return 3;
      default:
        return 0;
    }
  }

  void _selecionar(int index) {
    if (index == 2) {
      _abrirCadastroRapido();
      return;
    }

    setState(() => _selectedIndex = index);
  }

  void _abrirCadastroRapido() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return CadastroRapidoSheet(
          onOpenFullForm: () {
            Navigator.pop(sheetContext);
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdicionarTransacaoPage(),
                ),
              );
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _pageIndex,
        children: [
          HomeDashboardPage(
            onOpenContas: () => _selecionar(1),
            onOpenHistory: () => _selecionar(3),
          ),
          PendenciasPage(mesSelecionado: DateTime.now()),
          const LancamentosPage(embedded: true),
          const MaisPage(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirCadastroRapido,
        tooltip: 'Adicionar movimentação',
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: AppColors.surface,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 64,
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                _itemNavegacao(
                  index: 0,
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home_rounded,
                  label: 'Início',
                ),
                _itemNavegacao(
                  index: 1,
                  icon: Icons.receipt_long_outlined,
                  selectedIcon: Icons.receipt_long_rounded,
                  label: 'Contas',
                ),
                const SizedBox(width: 64),
                _itemNavegacao(
                  index: 3,
                  icon: Icons.history_rounded,
                  selectedIcon: Icons.history_rounded,
                  label: 'Histórico',
                ),
                _itemNavegacao(
                  index: 4,
                  icon: Icons.grid_view_outlined,
                  selectedIcon: Icons.grid_view_rounded,
                  label: 'Mais',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemNavegacao({
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final selecionado = _selectedIndex == index;
    final cor = selecionado ? AppColors.accentBlue : AppColors.textMuted;

    return Expanded(
      child: InkWell(
        onTap: () => _selecionar(index),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selecionado ? selectedIcon : icon,
                color: cor,
                size: 22,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: cor,
                  fontSize: 10,
                  fontWeight: selecionado ? FontWeight.w900 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
