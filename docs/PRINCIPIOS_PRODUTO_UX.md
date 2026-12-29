# Princípios de produto e experiência

## Diretriz central

O Finances deve ser um **organizador financeiro simples, com recursos avançados sob demanda**. A experiência principal precisa ser fácil para quem só quer registrar ganhos e gastos, acompanhar o resultado do mês e lembrar das contas. A profundidade existe, mas não deve competir com as tarefas cotidianas.

> O aplicativo pode ser poderoso por dentro sem parecer complexo por fora.

## Princípios de UX

1. **Simplicidade na experiência principal.** Priorizar registrar movimentações, consultar o resultado do mês e acompanhar contas.
2. **Recursos avançados sob demanda.** Relatórios, gráficos, filtros detalhados, planilha, gerenciamento de categorias e configurações ficam em áreas secundárias.
3. **Ajuda contextual.** Explicações curtas aparecem quando a pessoa encontra uma funcionalidade pela primeira vez ou demonstra precisar de orientação. Não há tutorial obrigatório, mensagens repetitivas ou bloqueios de fluxo.
4. **Automação nos bastidores.** O aplicativo calcula valores e organiza parcelas, recorrências e datas sem exigir que o usuário conheça as regras internas.
5. **Linguagem cotidiana.** Preferir “Recebi”, “Gastei”, “Preciso pagar” e “Resultado do mês”. Evitar termos contábeis quando não forem necessários.
6. **Poucos passos nas tarefas frequentes.** O cadastro comum deve pedir apenas o essencial. Opções adicionais aparecem progressivamente quando fizerem sentido.
7. **Confiança nos números.** A interface não deve confundir valores previstos com dinheiro efetivamente recebido ou pago.

## Organização funcional

### Experiência principal
- Início: resultado do mês, visão rápida de entradas e saídas e contas que exigem atenção.
- Contas: pagamentos pendentes e recebimentos aguardados, com ações claras.
- Adicionar: caminho rápido para registrar um ganho ou gasto; cadastro completo disponível quando necessário.
- Histórico: consulta de movimentações, com filtros detalhados sem sobrecarregar o fluxo inicial.

### Recursos avançados
- Relatórios mensais e anuais.
- Gráficos por categoria e evolução.
- Modo planilha.
- Filtros e ordenações detalhados.
- Gerenciamento de categorias.
- Exportação, importação e configurações.

Esses recursos devem continuar disponíveis. Simplificar a interface não significa remover funcionalidades úteis.

## Regras financeiras acordadas para orientar a implementação

- **Saldo mensal:** cada mês é analisado independentemente. Não transportar automaticamente o resultado de um mês para o seguinte.
- **Ganhos:** só entram no saldo quando o usuário confirma que recebeu. A data efetiva do recebimento determina o mês do realizado.
- **Gastos:** só entram no saldo realizado quando o usuário confirma o pagamento. A data efetiva do pagamento determina o mês do realizado.
- **Vencimento não é pagamento:** uma conta vencida continua pendente até confirmação explícita.
- **Previsão e realizado:** manter a distinção internamente, mas apresentar os conceitos com linguagem simples. O indicador mensal não deve ser chamado de saldo bancário ou dinheiro disponível se não representar o saldo real da conta.

## Critérios para novas funcionalidades

Antes de implementar, perguntar:
1. Isso resolve uma necessidade real do usuário?
2. Precisa aparecer na tela principal ou pode ficar sob demanda?
3. É possível automatizar a etapa?
4. A linguagem e o fluxo são compreensíveis sem manual?
5. A mudança preserva os dados e as funcionalidades existentes?

## Estratégia de evolução

1. Estabilizar compilação e integração das telas.
2. Corrigir e testar regras de datas, pagamentos, recebimentos e cálculos.
3. Aperfeiçoar a experiência principal sem remover funcionalidades.
4. Unificar a navegação.
5. Revisar recursos avançados e ajuda contextual.
6. Validar os fluxos em dispositivos móveis.

## Regra de segurança de mudanças

Preferir alterações pequenas e revisáveis. Não reescrever o motor financeiro nem migrar dados sem testes de regressão, plano de compatibilidade e validação explícita. Toda mudança visual deve preservar os fluxos existentes.