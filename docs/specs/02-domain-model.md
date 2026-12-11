# Modelo de domínio

## Entidades

### PersonAssisted

Representa a pessoa idosa acompanhada.

- `id`
- `name`
- `birthDate` opcional
- `notes` opcional
- `createdAt`
- `updatedAt`

### Medication

Representa o cadastro atual de um medicamento.

- `id`
- `personAssistedId`
- `name`
- `presentation` opcional
- `strength` opcional
- `form` opcional
- `administrationInstruction` opcional
- `notes` opcional
- `status`: `active` ou `inactive`
- `createdAt`
- `updatedAt`

### Schedule

Representa uma programação recorrente.

- `id`
- `medicationId`
- `time`
- `frequency`: `daily`, `weekly`, `interval`, `asNeeded` ou `custom`
- `daysOfWeek` opcional
- `intervalHours` opcional
- `startDate`
- `endDate` opcional
- `status`: `active` ou `inactive`
- `createdAt`
- `updatedAt`

`asNeeded` não cria ocorrências automáticas. Ele permite registrar uma
administração informada pelo usuário quando ocorrer.

### MedicationOccurrence

Representa uma ocorrência prevista ou registrada.

- `id`
- `scheduleId`
- `medicationId`
- `plannedAt`
- `status`: `pending`, `administered`, `notAdministered`, `postponed`,
  `cancelled`
- `actualAt` opcional
- `reason` opcional
- `notes` opcional
- `createdAt`
- `updatedAt`

### RecordEvent

Evento append-only usado para administração e correções.

- `id`
- `entityType`
- `entityId`
- `eventType`
- `occurredAt`
- `recordedAt`
- `actorLabel`
- `payload`
- `reason` opcional
- `supersedesEventId` opcional

### PharmacotherapyChange

Registro legível de alterações no cadastro ou programação.

- `id`
- `medicationId`
- `changeType`: `created`, `updated`, `activated`, `deactivated`,
  `scheduleAdded`, `scheduleChanged`, `scheduleRemoved`
- `beforeSnapshot` opcional
- `afterSnapshot`
- `recordedAt`
- `actorLabel`
- `reason` opcional

### GeneralNote

- `id`
- `personAssistedId`
- `text`
- `recordedAt`
- `actorLabel`

## Estados

```mermaid
stateDiagram-v2
    [*] --> Pending
    Pending --> Administered
    Pending --> NotAdministered
    Pending --> Postponed
    Pending --> Cancelled
    Administered --> Corrected
    NotAdministered --> Corrected
    Postponed --> Corrected
    Cancelled --> Corrected
    Corrected --> Corrected
```

Uma correção não muda o evento anterior. Ela cria um novo evento que referencia
o evento corrigido e é exibida como substituição na interface.

## Regras de validação

| ID | Regra |
|---|---|
| DOM-01 | Nome da pessoa assistida e nome do medicamento são obrigatórios. |
| DOM-02 | Nome deve conter ao menos dois caracteres visíveis. |
| DOM-03 | Horário deve estar em formato válido de 24 horas. |
| DOM-04 | Frequência semanal exige ao menos um dia da semana. |
| DOM-05 | Frequência por intervalo exige valor maior que zero. |
| DOM-06 | Data final não pode anteceder data inicial. |
| DOM-07 | Ocorrência administrativa não pode usar horário real futuro. |
| DOM-08 | Uma ocorrência só pode ter uma conclusão ativa. |
| DOM-09 | Correção exige motivo quando altera resultado administrativo. |
| DOM-10 | Exclusão lógica de medicamento preserva todas as entidades relacionadas. |
| DOM-11 | O sistema não pode inferir dose, frequência ou instrução ausente. |
| DOM-12 | Campos clínicos são dados informados pelo usuário, não validações clínicas. |

## Invariantes

- Todo evento pertence a uma pessoa assistida por relacionamento transitivo.
- Todo evento possui data de gravação e identificação local do autor.
- Nenhum evento histórico é atualizado ou removido.
- Um evento corrigido deve apontar para outro evento existente.
- A representação atual de uma ocorrência é derivada do último evento aplicável.
- Os dados exportados devem reproduzir a mesma representação apresentada no app.
