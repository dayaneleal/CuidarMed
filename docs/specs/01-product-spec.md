# Especificação de produto

## Visão

O CuidarMed oferece uma visão diária da rotina medicamentosa, permite registrar
o que ocorreu e mantém um histórico auditável das alterações cadastradas.

## Usuários

### Cuidador principal

Responsável pelo cadastro e acompanhamento diário. Precisa registrar ações com
poucos passos e consultar informações rapidamente.

### Cuidador auxiliar

Acompanha a rotina em momentos específicos. Precisa entender o que já foi feito
e registrar novas administrações sem alterar a farmacoterapia.

### Familiar ou responsável

Consulta o histórico e prepara informações para atendimentos de saúde.

## Jornada principal

1. O cuidador cadastra a pessoa assistida.
2. O cuidador registra medicamentos e suas programações.
3. O aplicativo apresenta os horários do dia.
4. O cuidador registra administração, não administração ou adiamento.
5. O aplicativo salva o evento e atualiza o resumo diário.
6. O cuidador consulta o histórico ou exporta um relatório.

## Escopo do MVP

### Incluído

- Cadastro da pessoa assistida.
- Cadastro de medicamentos.
- Cadastro de horários e frequência.
- Visualização diária por período.
- Registro de administração.
- Registro de não administração, adiamento e cancelamento.
- Motivo opcional para exceções.
- Histórico de eventos administrativos.
- Histórico de alterações da farmacoterapia.
- Observações gerais do cuidador.
- Busca por medicamento.
- Sugestões de nomes, concentrações e formas obtidas de um catálogo público,
  com fallback local.
- Exportação em PDF ou texto compartilhável.
- Notificações locais.
- Configurações de acessibilidade e lembrete.

### Excluído do MVP

- Diagnóstico ou recomendação clínica.
- Prescrição ou ajuste de dose.
- Integração com prontuário ou farmácia.
- Sincronização em nuvem.
- Autenticação, contas ou perfis online.
- Comunicação com servidores para armazenamento, autenticação, sincronização
  ou transmissão de dados pessoais.
- Compartilhamento simultâneo entre aparelhos.
- Reconhecimento de medicamentos por foto.
- Scanner de código de barras.
- Telemedicina.
- Análise automática de interações medicamentosas.

## Requisitos funcionais

| ID | Requisito |
|---|---|
| RF-01 | O usuário pode cadastrar uma pessoa assistida com nome, data de nascimento opcional e observações opcionais. |
| RF-02 | O usuário pode cadastrar um medicamento com nome, apresentação, concentração, forma, instrução de administração e observações. |
| RF-03 | O usuário pode cadastrar uma ou mais programações por medicamento, incluindo horário, frequência e período de vigência. |
| RF-04 | O usuário pode ativar ou desativar um medicamento sem apagar seu histórico. |
| RF-05 | O usuário pode visualizar uma agenda diária agrupada por manhã, tarde, noite e madrugada. |
| RF-06 | O usuário pode marcar uma administração como realizada informando data e hora reais. |
| RF-07 | O usuário pode registrar não administração, adiamento ou cancelamento com motivo opcional. |
| RF-08 | O usuário pode corrigir um evento registrado, mantendo o evento original no histórico. |
| RF-09 | O usuário pode consultar o histórico por período, medicamento e tipo de evento. |
| RF-10 | O usuário pode consultar todas as alterações de cadastro, ativação, desativação e programação. |
| RF-11 | O usuário pode adicionar observações gerais com data e autoria local. |
| RF-12 | O usuário pode buscar medicamentos pelo nome. |
| RF-13 | O usuário pode exportar um relatório de medicamentos e eventos em formato legível. |
| RF-14 | O usuário pode configurar lembrete local por medicamento ou por agenda. |
| RF-15 | O usuário pode excluir definitivamente os dados após confirmação explícita. |
| RF-16 | O aplicativo deve apresentar aviso de uso não clínico em primeiro acesso e nas configurações. |
| RF-17 | O aplicativo deve permitir o uso completo sem autenticação ou conexão com internet. |
| RF-18 | O formulário de medicamento pode consultar um catálogo público somente para sugestões, sem enviar dados pessoais ou de saúde. |

## Requisitos não funcionais

| ID | Requisito |
|---|---|
| RNF-01 | Funcionalidades essenciais devem funcionar integralmente offline após instalado. |
| RNF-02 | Os dados devem permanecer no dispositivo no MVP. |
| RNF-03 | Dados sensíveis devem ser armazenados com proteção oferecida pela plataforma. |
| RNF-04 | Operações locais comuns devem concluir em até 300 ms em dispositivo compatível. |
| RNF-05 | A interface deve suportar texto ampliado até 200% sem perda de conteúdo essencial. |
| RNF-06 | A aplicação deve oferecer contraste adequado e rótulos acessíveis. |
| RNF-07 | A aplicação deve preservar dados em caso de interrupção durante uma gravação. |
| RNF-08 | O relatório exportado deve identificar período, origem dos dados e data de geração. |
| RNF-09 | O aplicativo não pode transmitir dados pessoais ou de saúde; consultas externas são limitadas a termos públicos de busca de medicamentos e devem ter fallback local. |
| RNF-10 | A aplicação deve registrar falhas técnicas sem incluir dados pessoais em logs. |
| RNF-11 | O MVP não deve exigir conta, senha, código de acesso ou autenticação externa. |

## Regras de produto

- Um medicamento pode possuir várias programações, mas não duas programações
  idênticas no mesmo horário e período.
- Uma ocorrência pode ser concluída apenas uma vez; novas correções são eventos
  separados.
- A hora real não pode ser futura em relação ao horário do dispositivo.
- A exclusão de um medicamento não apaga eventos já registrados.
- O histórico deve mostrar autor, data de criação e motivo de alteração.
- O usuário pode editar somente dados atuais; eventos históricos permanecem
  imutáveis.
- A exportação deve conter os dados atuais e os eventos solicitados, sem ocultar
  correções.
