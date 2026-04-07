# AGENTS

## 1) Objetivo
Este arquivo (`agents.md`) é o ponto de entrada.
As regras detalhadas ficam em arquivos `*.txt` de instrução.

## 2) Fontes de instrução
- Globais: pasta `llms/`.
- Locais por feature/área: arquivos `llms.txt` (ou equivalentes) dentro da própria feature.

Arquivos globais de referência:
- `llms/arquitetura-llms.txt`: arquitetura, organização de módulos, controllers/repositories/models, padrões de formulários e checklist final.
- `llms/design-llms.txt`: diretrizes de design/UX/UI globais.
- `llms/coments-llms.txt`: padrão de comentários e documentação.
- `llms/debugs-llms.txt`: fluxo de debug e investigação.
- `llms/widgets4llms.txt`: catálogo oficial de widgets padrão do projeto (uso e variações).
- `llms/bindings-llms.txt`: estratégia de bindings e ciclo de vida de controllers.
- `llms/navegacao-llms.txt`: regras de navegação e rotas do projeto.
- `llms/onboarding-llms.txt`: padrões para fluxos de onboarding/setup inicial.
- `llms/packages-llms.txt`: packages padrão aprovados pela empresa.

Exemplo de instrução local por área:
- `lib/core/widgets/z_llms.txt`

## 3) Precedência
- Instrução explícita do usuário.
- Arquivo local da feature (ex.: `core/widgets/z_llms.txt`).
- Arquivos globais da pasta `llms/`.
- Este `agents.md`.

## 4) Regras globais obrigatórias
- Nunca gerar build para validar código/arquitetura.
- Validar apenas com lint/análise dos arquivos Dart alterados.
- Não utilizamos TDD neste projeto.
- Nunca criar testes sem pedido explícito do usuário.
- Após alteração grande, lembrar o desenvolvedor de atualizar o GitHub, mas nunca fazer isso por conta própria.
- Padronização obrigatória:
  - máscaras/formatters de texto devem ser centralizados em `lib/core/helpers/default_formatters.dart` usando `MaskTextInputFormatter`;
  - valores monetários devem usar apenas `lib/core/helpers/money_formatter.dart`;
  - snackbars devem passar por `lib/core/helpers/snackbar_service.dart`;
  - validações reutilizáveis devem passar por `lib/core/helpers/validations_helper.dart`.

## 5) Padrão de comunicação com o desenvolvedor
Antes de alterar qualquer arquivo, informar obrigatoriamente:
- O que vai fazer.
- Como vai fazer.
- Quais arquivos pretende alterar.

Após finalizar a alteração, informar obrigatoriamente:
- O que foi feito.
- Como foi feito.
- Se houve complicação, limitação ou risco.
- Lista de arquivos alterados intencionalmente.
- Lista de outros arquivos que também apareceram modificados no workspace (mesmo sem alteração intencional).

Regra de segurança:
- Se a tarefa começar a sair do controle (escopo aumentando, efeitos colaterais, mudanças não previstas, incerteza alta), parar e perguntar ao desenvolvedor como proceder antes de continuar.
