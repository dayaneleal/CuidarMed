---
name: cuidarmed
description: Implementa, corrige e revisa funcionalidades do CuidarMed seguindo o SDD, a Clean Architecture Flutter, a segurança clínica, a privacidade e o funcionamento offline do projeto. Use para qualquer alteração em Dart, Flutter, Drift, Android, iOS, testes, documentação ou especificações deste repositório.
---

# Skill do projeto CuidarMed

## Fonte de verdade

Antes de alterar o projeto:

1. Leia a constituição em `docs/specs/00-constitution.md`.
2. Consulte os documentos relevantes em `docs/specs/` na ordem definida pelo
   `README.md`.
3. Preserve os requisitos, regras de domínio e critérios de aceite relacionados
   à mudança.
4. Quando uma alteração ampliar ou contradizer uma especificação, atualize a
   especificação antes da implementação e registre a decisão de forma clara.

Não deduza requisitos clínicos nem invente comportamento não especificado.

## Limites não negociáveis

- O aplicativo não diagnostica, prescreve, ajusta doses, interpreta exames ou
  recomenda tratamentos.
- Não substitua orientação médica, farmacêutica ou de outro profissional.
- Alertas são lembretes organizacionais, não alarmes clínicos.
- Não use linguagem que atribua eficácia clínica ao medicamento.
- Todo conteúdo clínico exibido deve ser fornecido pelo usuário ou por uma
  fonte profissional identificada.
- O MVP funciona offline para funcionalidades essenciais, sem autenticação,
  contas, servidores próprios ou sincronização.
- Consultas externas são permitidas apenas para catálogo público de
  medicamentos, usando o termo pesquisado como dado público.
- Não envie dados pessoais, registros administrativos ou informações de saúde
  para APIs externas.
- Dados pessoais e de saúde permanecem no dispositivo.
- Não registre dados pessoais em logs, analytics, mensagens de erro ou testes.
- Preserve o histórico: eventos anteriores são append-only e correções criam
  novos eventos que referenciam os anteriores.
- A exclusão lógica deve preservar eventos e entidades relacionadas.

## Arquitetura

Use a estrutura existente:

- `domain`: entidades, value objects, regras, interfaces e casos de uso.
- `data`: Drift, mapeadores, repositórios, serviços locais e integrações
  nativas.
- `presentation`: controllers `ChangeNotifier`, páginas, widgets e estados.
- `core`: erros, resultado, DI, utilitários e componentes compartilhados.
- `app`: tema, roteamento e configuração global.

Regras:

- O domínio não depende de Flutter, banco de dados ou implementação concreta.
- GetIt é o service locator único. Use `registerLazySingleton` para serviços
  compartilhados e `registerFactory` para controllers com ciclo de vida curto.
- Provider ou `ChangeNotifierProvider` gerencia o estado da apresentação.
- Widgets não acessam banco, GetIt ou serviços externos diretamente.
- Repositórios e serviços são abstraídos por interfaces no domínio.
- Use `Result<T, Failure>` para falhas esperadas.
- Falhas técnicas devem ter código estável e mensagem segura ao usuário.
- Preserve padrões, nomes e organização já usados no projeto.

## Regras de domínio

Respeite especialmente:

- Nome da pessoa assistida e nome do medicamento são obrigatórios e devem ter
  pelo menos dois caracteres visíveis.
- Frequência semanal exige dias da semana; frequência por intervalo exige
  valor positivo.
- A data final não pode anteceder a inicial.
- Horários reais não podem ser futuros.
- Uma ocorrência só pode ter uma conclusão ativa.
- Correções administrativas exigem motivo quando alteram o resultado.
- Campos clínicos são dados informados pelo usuário, não validações clínicas.
- `asNeeded` não gera ocorrências automáticas.
- A representação atual deriva do último evento aplicável.
- Exportações devem representar os mesmos dados exibidos no aplicativo.

## Implementação

Ao implementar:

1. Identifique o requisito e as regras de domínio afetadas.
2. Examine os arquivos semelhantes antes de criar abstrações ou padrões novos.
3. Faça mudanças pequenas e completas, mantendo a API existente quando possível.
4. Preserve transações, integridade referencial e comportamento offline.
5. Inclua estados de carregamento, vazio, erro e sucesso quando aplicável.
6. Use textos claros e neutros, localizados pelo mecanismo existente.
7. Garanta suporte a texto ampliado, contraste, leitor de tela e navegação
   acessível.
8. Não adicione dependências sem necessidade comprovada.
9. Não introduza permissões, analytics ou rastreamento sem especificação
   explícita e revisão de segurança.
10. Para consultas externas, preserve fallback local, timeout e tratamento
    explícito de falha.

## Testes

Adicione testes relevantes ao comportamento alterado:

- domínio: validações, transições e invariantes;
- dados: mapeamentos, migrações e transações;
- apresentação: estados principais e fluxos críticos;
- integração: cadastro, registro diário, correção, histórico e exportação.

Use o padrão existente com `flutter_test`, `integration_test` e `mocktail`.
Não teste constantes, getters triviais ou detalhes de framework.

Execute o menor conjunto necessário durante o desenvolvimento e depois:

```powershell
flutter analyze
flutter test
```

Para alterações em banco ou plataforma, execute também os testes específicos
de migração, persistência e Android/iOS quando disponíveis.

## Revisão de mudanças

Antes de concluir, confirme:

- os requisitos e critérios de aceite relacionados continuam válidos;
- o histórico permanece íntegro e auditável;
- as funcionalidades essenciais funcionam sem rede;
- consultas externas enviam somente termos públicos de catálogo;
- nenhum dado pessoal aparece em logs ou erros;
- o texto não sugere orientação clínica;
- estados vazios, erros e recuperação estão cobertos;
- acessibilidade e texto ampliado não foram degradados;
- análises e testes relevantes passaram;
- documentação diretamente relacionada foi atualizada.
