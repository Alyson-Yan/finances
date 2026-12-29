# Continuidade para o Codex: reformulação de UX/UI

## Contexto e objetivo

Este repositório contém um aplicativo financeiro Flutter já funcional. O objetivo atual NÃO é reescrever o aplicativo nem remover funcionalidades. Queremos melhorar a experiência cotidiana, tornando a interface simples, rápida e intuitiva para pessoas assalariadas com pouco tempo e orçamento apertado.

A referência de experiência é a simplicidade de registrar uma mensagem no WhatsApp: ações frequentes devem exigir poucos toques, apresentar poucos campos inicialmente e não obrigar o usuário a navegar por telas complexas.

**Princípio inegociável:** preservar toda a lógica financeira, os dados, as regras, as funcionalidades detalhadas e os fluxos já existentes. A reformulação deve atuar principalmente na camada visual, navegação e organização da informação.

## Direção de UX/UI aprovada

Nova navegação principal com cinco áreas:

1. **Início**: visão rápida do mês, saldo previsto, entradas, saídas, valores pagos e pendentes, contas prioritárias e movimentações recentes.
2. **Contas**: pendências e pagamentos, mantendo acesso às operações atuais de contas.
3. **Adicionar**: ação central de destaque que abre um cadastro rápido.
4. **Histórico**: lançamentos existentes, com seus filtros e recursos preservados.
5. **Mais**: central para funcionalidades menos frequentes, incluindo relatórios, categorias, modo planilha, configurações e cadastro completo.

### Cadastro rápido

O cadastro rápido é uma porta de entrada simplificada, não substitui o formulário completo.

Deve permitir registrar rapidamente:
- Tipo: gasto ou ganho.
- Nome/descrição.
- Valor.
- Categoria.
- Data (hoje por padrão).

Deve continuar existindo um caminho evidente para o cadastro completo, com parcelamentos, recorrências, despesas fixas e demais campos/opções avançadas.

### Tela inicial

Priorizar:
- Saldo previsto do mês.
- Entradas e saídas.
- Quanto já foi pago e quanto falta pagar.
- Contas pendentes mais importantes.
- Movimentações recentes.
- Atalho para relatórios, sem sobrecarregar a Home.

Evitar cartões redundantes, informações duplicadas, excesso de seções e linguagem financeira desnecessariamente técnica.

### Diretrizes visuais

- Interface limpa, direta e consistente com o tema atual.
- Alvos de toque confortáveis.
- Navegação inferior acessível pelo polegar.
- Poucos passos nas tarefas frequentes.
- Cores funcionais: ganhos, gastos, pendências e pagamentos.
- Opções avançadas continuam acessíveis, mas não precisam ficar expostas o tempo todo.
- Modo planilha permanece disponível como visualização alternativa, não deve ser removido.

## Estado da implementação enviado ao GitHub

Repositório: `Alyson-Yan/finances`
Branch: `main`

Arquivos adicionados:
- `financeiro_app/lib/screens/main_shell.dart`: shell com navegação inferior.
- `financeiro_app/lib/screens/home_dashboard_page.dart`: nova Home simplificada.
- `financeiro_app/lib/screens/mais_page.dart`: central de funcionalidades.
- `financeiro_app/lib/widgets/cadastro_rapido_sheet.dart`: cadastro rápido em bottom sheet.

Arquivos alterados:
- `financeiro_app/lib/main.dart`: rota inicial aponta para `MainShell`; tela inicial antiga foi mantida em rota separada.
- `financeiro_app/lib/routes/app_routes.dart`: adicionada rota `inicioDetalhado`.
- `financeiro_app/lib/screens/lancamentos_page.dart`: removido drawer e FAB próprios para integrar a tela à navegação principal.

A rota antiga da Home está registrada como `AppRoutes.inicioDetalhado` (`/inicio-detalhado`).

## O que fazer na sessão de teste

Primeiro, inspecione o estado real do repositório e as alterações já feitas. Não assuma que o código compila. Não sobrescreva mudanças sem entender o conteúdo atual.

Execute no diretório Flutter:
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Se `flutter test` não tiver testes configurados ou falhar por testes preexistentes, informe separadamente. Corrija erros introduzidos pela nova interface sem fazer refatorações desnecessárias.

### Checklist funcional obrigatório

1. Aplicativo inicia na nova navegação.
2. Navegação inferior alterna entre Início, Contas, Histórico e Mais.
3. Botão central abre cadastro rápido.
4. Cadastro rápido salva gasto e ganho corretamente.
5. Categoria e data são persistidas corretamente.
6. Cadastro completo continua acessível e mantém parcelamentos/recorrências/despesas fixas.
7. Contas permite consultar pendências e marcar/desmarcar pagamento conforme a regra existente.
8. Histórico mantém filtros, ordenação, edição/exclusão e demais ações existentes.
9. Relatórios continuam abrindo e exibindo os dados corretos.
10. Categorias continuam podendo ser criadas/editadas.
11. Modo planilha continua acessível e funcionando.
12. Configurações continuam acessíveis.
13. Os dados existentes antes da atualização permanecem intactos.
14. Testar em tela pequena e grande, teclado aberto e conteúdo com nomes/valores longos.
15. Verificar se o botão central/FAB não cobre conteúdo nem conflita com a navegação inferior.

## Cuidados técnicos importantes

- Antes de alterar qualquer arquivo, leia sua versão atual e entenda os modelos, rotas e contratos existentes.
- Não invente métodos de model. Confirme as assinaturas em `FinanceiroModel`, `Transacao`, `AppConfigModel` e demais classes.
- Não altere o formato de persistência, nomes de chaves, regras de parcelas, recorrências, datas, status de pagamento ou cálculos financeiros para resolver problemas visuais.
- Não remova telas antigas. Se uma função ainda não estiver encaixada na navegação nova, mantenha um caminho acessível para ela.
- Não substitua telas detalhadas por versões simplificadas que percam recursos.
- Corrija problemas de layout responsivo, overflow, acessibilidade e estados vazios.
- Evite dependências novas, salvo necessidade justificada.
- Não declare que algo foi testado se não foi executado.
- Faça alterações pequenas, verificáveis e explique cada uma.
- Se encontrar inconsistência no código já enviado, priorize preservar o comportamento funcional do app e explique a correção.

## Critério de sucesso

Uma pessoa deve conseguir abrir o aplicativo, entender rapidamente sua situação financeira e registrar uma movimentação cotidiana em poucos segundos. Ao mesmo tempo, usuários que precisam de controle detalhado continuam tendo acesso a todos os recursos que já existiam.

A nova interface deve simplificar o acesso às funcionalidades, nunca simplificar ou enfraquecer as regras financeiras por trás delas.
