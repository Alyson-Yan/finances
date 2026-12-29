import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/financeiro_model.dart';
import '../theme/app_theme.dart';
import '../utils/formatadores.dart';

class CadastroRapidoSheet extends StatefulWidget {
  final VoidCallback onOpenFullForm;

  const CadastroRapidoSheet({
    super.key,
    required this.onOpenFullForm,
  });

  @override
  State<CadastroRapidoSheet> createState() => _CadastroRapidoSheetState();
}

class _CadastroRapidoSheetState extends State<CadastroRapidoSheet> {
  final _nomeController = TextEditingController();
  final _valorController = TextEditingController();

  String _tipo = 'Gasto';
  String _categoria = 'Sem categoria';
  DateTime _data = DateTime.now();

  @override
  void dispose() {
    _nomeController.dispose();
    _valorController.dispose();
    super.dispose();
  }

  double _lerValor(String texto) {
    var valor = texto
        .replaceAll('R$', '')
        .replaceAll(' ', '')
        .trim();

    if (valor.contains(',')) {
      valor = valor.replaceAll('.', '').replaceAll(',', '.');
    }

    return double.tryParse(valor) ?? 0;
  }

  Future<void> _selecionarData() async {
    final selecionada = await showDatePicker(
      context: context,
      initialDate: _data,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selecionada != null) {
      setState(() => _data = selecionada);
    }
  }

  void _salvar() {
    final nome = _nomeController.text.trim();
    final valor = _lerValor(_valorController.text);

    if (nome.isEmpty || valor <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe o nome e um valor válido.')),
      );
      return;
    }

    context.read<FinanceiroModel>().adicionarTransacao(
          nome,
          '',
          valor,
          _tipo,
          _categoria,
          data: _data,
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<FinanceiroModel>();
    final categorias = <String>{
      'Sem categoria',
      ...model.categorias.map((categoria) => categoria.nome),
    }.toList();

    if (!categorias.contains(_categoria)) {
      _categoria = 'Sem categoria';
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textMuted,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Nova movimentação',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _tipoBotao(
                    titulo: 'Gasto',
                    selecionado: _tipo == 'Gasto',
                    cor: AppColors.danger,
                    icon: Icons.arrow_upward_rounded,
                    onTap: () => setState(() => _tipo = 'Gasto'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _tipoBotao(
                    titulo: 'Ganho',
                    selecionado: _tipo == 'Ganho',
                    cor: AppColors.success,
                    icon: Icons.arrow_downward_rounded,
                    onTap: () => setState(() => _tipo = 'Ganho'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nomeController,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'O que foi?',
                hintText: 'Ex.: Mercado, gasolina, salário...',
                prefixIcon: Icon(Icons.edit_outlined),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _valorController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _salvar(),
              decoration: const InputDecoration(
                labelText: 'Valor',
                prefixText: 'R$ ',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _categoria,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Categoria',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: categorias.map((categoria) {
                return DropdownMenuItem(
                  value: categoria,
                  child: Text(categoria),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _categoria = value);
              },
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Data: ' + _data.day.toString().padLeft(2, '0') + '/' + _data.month.toString().padLeft(2, '0') + '/' + _data.year.toString(),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _selecionarData,
                  icon: const Icon(Icons.calendar_month_outlined, size: 18),
                  label: const Text('Alterar'),
                ),
              ],
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _salvar,
                child: Text(_tipo == 'Gasto' ? 'Salvar gasto' : 'Salvar ganho'),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: TextButton(
                onPressed: widget.onOpenFullForm,
                child: const Text('Precisa parcelar ou repetir? Abrir cadastro completo'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tipoBotao({
    required String titulo,
    required bool selecionado,
    required Color cor,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: selecionado ? cor.withValues(alpha: 0.14) : AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selecionado ? cor : AppColors.border,
            width: selecionado ? 1.4 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: cor, size: 18),
            const SizedBox(width: 7),
            Text(
              titulo,
              style: TextStyle(
                color: selecionado ? cor : AppColors.textSecondary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
