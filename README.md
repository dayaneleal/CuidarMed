# CuidarMed

O CuidarMed é um aplicativo mobile para familiares e cuidadores organizarem
informações sobre medicamentos, acompanharem administrações programadas e
consultarem o histórico de alterações da farmacoterapia.

O produto é uma ferramenta de organização e registro. Ele **não realiza
diagnósticos, prescrições ou recomendações clínicas**.

## Especificações SDD

Este projeto usa **Specification-Driven Development (SDD)**. A implementação
deve seguir os documentos abaixo, nesta ordem:

1. [Constituição do produto](docs/specs/00-constitution.md)
2. [Especificação de produto](docs/specs/01-product-spec.md)
3. [Modelo de domínio](docs/specs/02-domain-model.md)
4. [Especificação de UX](docs/specs/03-ux-spec.md)
5. [Arquitetura Flutter](docs/specs/04-flutter-architecture.md)
6. [Plano de implementação](docs/specs/05-implementation-plan.md)
7. [Critérios de aceite](docs/specs/06-acceptance-criteria.md)

## Skill do projeto

A skill [`cuidarmed`](.github/skills/cuidarmed/SKILL.md) funciona como uma
extensão modular do agente. Ela transforma as especificações do projeto em
instruções operacionais para implementação, correção e revisão, cobrindo
arquitetura, privacidade, segurança clínica, funcionamento offline e testes.

As especificações continuam sendo a fonte de verdade; a skill orienta como
aplicá-las de forma consistente durante o trabalho com o código.

## Princípios

- Segurança e clareza acima de automação clínica.
- Funcionamento offline para as funcionalidades essenciais, sem autenticação,
  servidores próprios ou sincronização.
- Clean Architecture com `domain`, `data` e `presentation`.
- GetIt para dependências e Provider para estado.
- Registro fiel do que foi informado pelo usuário, sem inferências médicas.
- Informação acessível ao cuidador durante atendimentos de saúde.
- Dados locais protegidos e exportáveis pelo usuário.
- Interface simples, legível e utilizável em situações de rotina intensa.

## Estado atual

O MVP Flutter está implementado:

- Clean Architecture com `domain`, `data` e `presentation`.
- GetIt para dependências e Provider para estado.
- Drift/SQLite para persistência local.
- Tema claro e escuro baseado no design system do Stitch.
- Aviso inicial de uso não clínico persistido localmente.
- Navegação inicial com GoRouter.
- Pessoa assistida, medicamentos e programações.
- Agenda diária, ocorrências e correções.
- Histórico filtrável e exportação local em PDF/texto.
- Notificações locais e gerenciamento completo dos dados.
- Testes de regras, casos de uso e interface.

O aplicativo mantém seus dados locais e funciona offline para cadastro,
registro, consulta e exportação. A busca de medicamentos pode consultar um
catálogo público apenas para sugestões; dados pessoais ou de saúde não são
enviados.

## Executar

```powershell
flutter pub get
flutter run
```

## Qualidade automatizada

Os hooks locais executam `flutter analyze` e `flutter test` antes de cada
`git push`. Para habilitá-los:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install-hooks.ps1
```

Os Pull Requests também são validados pelo workflow `Quality`. O título deve
seguir Conventional Commits:

```text
feat(medication): adicionar busca por nome
fix(notifications): corrigir agendamento
refactor(history): simplificar filtros
```
