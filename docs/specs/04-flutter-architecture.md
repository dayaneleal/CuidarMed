# Arquitetura Flutter

## Tecnologia

- Flutter com Dart.
- Material 3.
- Clean Architecture com camadas `domain`, `data` e `presentation`.
- Injeção de dependências: GetIt.
- Gerenciamento de estado: Provider.
- Persistência local: Drift sobre SQLite.
- Navegação: go_router.
- Internacionalização: `intl` e arquivos ARB.
- Testes: flutter_test, integration_test e mocktail.
- Notificações locais: plugin compatível com Android e iOS.
- Exportação: geração local de PDF/texto.

## Estrutura proposta

```text
lib/
  app/
    router/
    theme/
    l10n/
  core/
    errors/
    di/
    result/
    utils/
    widgets/
  features/
    person_assisted/
      data/
      domain/
      presentation/
    medication/
      data/
      domain/
      presentation/
    schedule/
      data/
      domain/
      presentation/
    occurrence/
      data/
      domain/
      presentation/
    history/
      data/
      domain/
      presentation/
    export/
      data/
      domain/
      presentation/
    settings/
      data/
      domain/
      presentation/
test/
  fixtures/
  integration/
  unit/
  widget/
```

## Camadas

### Domain

- entidades e value objects;
- regras de validação;
- interfaces de repositório;
- casos de uso;
- erros de domínio.

Não deve depender de Flutter ou de banco de dados.

### Data

- tabelas Drift;
- mapeadores;
- implementações de repositório;
- migradores;
- serviços de exportação e notificações.

### Presentation

- `ChangeNotifier` ou `Provider` para estado da tela;
- páginas;
- widgets;
- estados carregável, vazio, erro e sucesso.

## Injeção de dependências

- GetIt é o service locator único da aplicação.
- `registerLazySingleton` é usado para bancos, repositórios e serviços.
- `registerFactory` é usado para controllers de telas com ciclo de vida curto.
- A configuração fica em `core/di/service_locator.dart`.
- O domínio recebe interfaces, nunca implementações concretas.
- Testes podem substituir registros antes de criar o aplicativo.

## Estado da apresentação

- Cada feature expõe um controller baseado em `ChangeNotifier`.
- As páginas usam `ChangeNotifierProvider` ou `Provider`.
- O controller depende apenas de casos de uso e apresenta estados explícitos.
- Widgets não acessam banco ou GetIt diretamente.
- O estado não deve conter dados pessoais em logs ou mensagens técnicas.

## Dependências entre camadas

- `presentation` depende de `domain` e pode depender de `core` e `app`.
- `data` depende de `domain` e pode depender de `core`.
- `domain` não depende de `data`, `presentation`, Flutter ou banco de dados.
- `presentation` não importa classes, interfaces ou serviços definidos em
  `data`.
- Páginas e widgets não acessam banco, GetIt, serviços externos ou
  implementações concretas diretamente.
- Dependências concretas são criadas pela configuração de DI em `core/di` e
  conectadas às abstrações do domínio.
- Controllers dependem de casos de uso ou interfaces do domínio, nunca de
  repositórios ou serviços concretos da camada `data`.

## Persistência

- SQLite local via Drift.
- Chaves UUID geradas no dispositivo.
- Timestamps UTC no armazenamento.
- Datas locais convertidas para UTC apenas na persistência.
- Migrações versionadas e testadas.
- Transações para alterações relacionadas.
- Soft delete para medicamentos e programações.
- Eventos históricos nunca são atualizados.

## Segurança

- Não implementar autenticação, contas, identidade online, backend próprio ou
  sincronização no MVP.
- Consultas externas são permitidas apenas para catálogo público de
  medicamentos, sem envio de dados pessoais ou de saúde.
- O aplicativo deve funcionar sem conexão para todas as funcionalidades
  essenciais.
- Toda consulta externa deve ter timeout, tratamento explícito de falha e
  fallback local.
- Não permitir que uma implementação futura envie dados pessoais ou de saúde
  sem nova especificação e aprovação de segurança.
- Não armazenar dados em logs ou analytics.
- Não incluir dados pessoais em mensagens de erro.
- Usar armazenamento protegido da plataforma para chaves, se houver.
- Limitar permissões ao necessário.
- Excluir dados locais de forma irreversível após confirmação.
- Não enviar dados pessoais ou de saúde para serviços externos no MVP.
- Não usar identificadores persistentes para rastreamento.
- Testar que consultas de catálogo não incluem dados pessoais ou de saúde e
  que o fallback local funciona sem rede.

## Estado e erros

Cada caso de uso retorna `Result<T, Failure>`:

- `ValidationFailure`;
- `NotFoundFailure`;
- `ConflictFailure`;
- `PersistenceFailure`;
- `ExportFailure`;
- `NotificationFailure`.

Falhas devem ser exibidas com mensagem compreensível e ação de recuperação.
Falhas técnicas não devem expor detalhes internos ao usuário.

## Notificações

- Criadas localmente a partir das programações.
- Reprogramadas após alteração de horário ou status.
- Canceladas ao desativar medicamento ou programação.
- Não devem conter informações clínicas além do nome do medicamento e horário.
- O usuário pode desativar notificações globalmente.
- A abertura da notificação leva à ocorrência correspondente.

## Exportação

- Gerada no dispositivo.
- Inclui data de geração, período e identificação do app.
- Inclui dados atuais e eventos selecionados.
- Contém aviso de confidencialidade.
- Compartilhamento usa a API nativa da plataforma.
- Nenhum arquivo é enviado automaticamente para servidor.

## Observabilidade

- Logs técnicos somente em ambiente de desenvolvimento.
- Eventos de diagnóstico sem dados pessoais.
- Telemetria desativada no MVP.
- Erros de persistência registrados com código estável e contexto mínimo.

## Testes

| Camada | Cobertura mínima |
|---|---|
| Domain | Todas as regras de validação e transições de estado. |
| Data | Migrações, mapeamentos e transações. |
| Presentation | Estados principais e fluxos críticos. |
| Integration | Cadastro, registro diário, correção, histórico e exportação. |

## Decisões técnicas futuras

Sincronização em nuvem não faz parte do produto atual. Uma eventual evolução
deverá ser especificada separadamente, com revisão jurídica, de privacidade,
segurança e consentimento antes de qualquer implementação.
