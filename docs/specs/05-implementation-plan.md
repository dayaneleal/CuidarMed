# Plano de implementação

## Ordem de entrega

### Fase 1 - Fundação

**Status:** concluída.

- Configurar projeto Flutter, lint, testes e internacionalização.
- Configurar GetIt, Provider e a estrutura Clean Architecture.
- Garantir que os dados pessoais e de saúde nunca são enviados pela rede.
- Implementar consulta opcional de catálogo público com fallback local.
- Criar tema, componentes básicos e navegação.
- Implementar erro, resultado e abstrações de persistência.
- Criar banco Drift e migração inicial.
- Entregar tela de aviso de uso não clínico.

**Critério de saída:** aplicação inicial executável, testável e offline.

### Fase 2 - Pessoa assistida

**Status:** concluída.

- Implementar entidade e repositório.
- Criar cadastro, edição e estado vazio.
- Persistir dados e validar campos.
- Cobrir domínio, widget e integração.

**Critério de saída:** pessoa assistida pode ser cadastrada e editada.

### Fase 3 - Medicamentos e programações

**Status:** concluída.

- Implementar medicamento, programação e histórico de alterações.
- Criar cadastro, edição, ativação e desativação.
- Criar listagem e busca.
- Aplicar regras de validade e conflitos.

**Critério de saída:** farmacoterapia atual pode ser gerenciada sem perda de
histórico.

### Fase 4 - Agenda e ocorrências

**Status:** concluída.

- Gerar ocorrências previstas.
- Criar agenda diária agrupada por período.
- Implementar registro administrativo e correção.
- Atualizar resumo diário.

**Critério de saída:** usuário consegue registrar a rotina do dia.

### Fase 5 - Histórico e exportação

**Status:** concluída.

- Implementar filtros e linha do tempo.
- Gerar relatório em texto e PDF.
- Incluir dados atuais e eventos.
- Testar compartilhamento e confidencialidade.

**Critério de saída:** histórico completo pode ser consultado e exportado.

### Fase 6 - Notificações e acessibilidade

**Status:** concluída.

- Implementar notificações locais.
- Configurar permissões e cancelamento.
- Validar texto ampliado, contraste e leitores de tela.
- Executar testes em dispositivos reais.

**Critério de saída:** MVP acessível e utilizável em Android e iOS.

### Fase 7 - Qualidade e lançamento

**Status:** concluída.

- Executar suíte completa.
- Executar teste de migração e recuperação.
- Revisar linguagem clínica.
- Validar exclusão completa dos dados.
- Preparar documentação e publicação.

**Critério de saída:** critérios de aceite aprovados.

## Dependências

```mermaid
flowchart LR
    Foundation --> Person[Pessoa assistida]
    Foundation --> Medication[Medicamentos]
    Person --> Medication
    Medication --> Schedule[Programações]
    Schedule --> Occurrence[Ocorrências]
    Occurrence --> History[Histórico]
    Occurrence --> Export[Exportação]
    Schedule --> Notifications[Notificações]
    History --> Release[Lançamento]
    Export --> Release
    Notifications --> Release
```

## Riscos

| Risco | Mitigação |
|---|---|
| Linguagem interpretada como orientação clínica | Revisão textual e testes de conteúdo. |
| Perda de histórico em correções | Eventos append-only e testes de persistência. |
| Notificações inconsistentes | Reprogramação transacional e teste por plataforma. |
| Dados sensíveis expostos | Armazenamento local, logs mínimos e revisão de segurança. |
| Transmissão indevida de dados | Requisitar somente termos públicos de catálogo, auditoria de tráfego e testes de privacidade. |
| Interface difícil para cuidadores | Testes de usabilidade com usuários reais. |
| Migrações com dados existentes | Fixtures, testes de cada versão e backup antes da migração. |

## Entregáveis por feature

Toda feature deve incluir:

- especificação funcional;
- modelo e regras;
- implementação por camadas;
- testes unitários, widget e integração conforme necessário;
- estados de interface;
- textos localizados;
- documentação de uso;
- revisão de segurança e linguagem.
