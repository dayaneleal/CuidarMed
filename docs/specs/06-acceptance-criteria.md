# Critérios de aceite

## AC-01 - Primeiro acesso

**Dado** que o usuário abre o aplicativo pela primeira vez,
**quando** ele lê o aviso inicial,
**então** entende que o app organiza registros e não oferece orientação clínica,
**e** pode continuar para o cadastro da pessoa assistida.

## AC-02 - Cadastro da pessoa assistida

**Dado** que o usuário informa um nome válido,
**quando** confirma o cadastro,
**então** a pessoa assistida é salva localmente,
**e** aparece no perfil do aplicativo.

**Dado** que o nome está vazio ou inválido,
**quando** o usuário tenta salvar,
**então** o formulário mostra erro sem apagar os demais dados.

## AC-03 - Cadastro de medicamento

**Dado** que o usuário informa nome e uma programação válida,
**quando** salva o medicamento,
**então** o medicamento fica ativo,
**e** uma alteração `created` é registrada no histórico.

## AC-04 - Agenda diária

**Dado** que existem programações para uma data,
**quando** o usuário abre a agenda,
**então** cada ocorrência aparece no período correspondente,
**e** mostra medicamento, horário e estado.

## AC-05 - Administração registrada

**Dado** uma ocorrência pendente,
**quando** o usuário registra administração com data e hora válidas,
**então** a ocorrência passa ao estado `administered`,
**e** o evento permanece disponível no histórico.

## AC-06 - Exceção administrativa

**Dado** uma ocorrência pendente,
**quando** o usuário registra não administração, adiamento ou cancelamento,
**então** o estado muda conforme a opção escolhida,
**e** o motivo informado aparece no histórico.

## AC-07 - Correção

**Dado** um evento administrativo concluído,
**quando** o usuário corrige o resultado,
**então** um novo evento é criado,
**e** o evento original continua disponível,
**e** a interface identifica claramente qual registro é atual.

## AC-08 - Alterações da farmacoterapia

**Dado** uma alteração de medicamento ou programação,
**quando** o usuário confirma a mudança,
**então** o histórico registra antes, depois, autor, data e motivo opcional,
**e** o cadastro atual reflete a alteração.

## AC-09 - Desativação

**Dado** um medicamento ativo,
**quando** o usuário o desativa,
**então** novas ocorrências deixam de ser geradas,
**e** ocorrências anteriores e dados cadastrais permanecem consultáveis.

## AC-10 - Histórico e filtros

**Dado** eventos existentes,
**quando** o usuário filtra por período, medicamento ou tipo,
**então** somente eventos compatíveis são exibidos,
**e** cada evento mostra data, autor e motivo quando houver.

## AC-11 - Exportação

**Dado** um período selecionado,
**quando** o usuário gera um relatório,
**então** o arquivo contém dados atuais, eventos do período, data de geração e
aviso de confidencialidade,
**e** nenhum dado é enviado automaticamente para a internet.

## AC-12 - Notificações

**Dado** uma programação ativa com lembrete habilitado,
**quando** chega o horário,
**então** uma notificação local é exibida,
**e** ao abrir a notificação o usuário chega à ocorrência correspondente.

## AC-13 - Persistência

**Dado** uma gravação interrompida pelo sistema,
**quando** o aplicativo é aberto novamente,
**então** o registro não fica parcialmente salvo,
**e** os dados anteriormente confirmados permanecem íntegros.

## AC-14 - Acessibilidade

**Dado** texto configurado em 200%,
**quando** o usuário navega pelas telas principais,
**então** conteúdo essencial não é cortado,
**e** todas as ações permanecem identificáveis e alcançáveis.

## AC-15 - Exclusão

**Dado** que o usuário solicita excluir todos os dados,
**quando** confirma a consequência final,
**então** os dados locais são removidos,
**e** o aplicativo volta ao estado inicial.

## AC-16 - Limites do produto

**Dado** qualquer tela ou mensagem do aplicativo,
**quando** o conteúdo é revisado,
**então** não há diagnóstico, prescrição, ajuste de dose ou recomendação clínica
gerada pelo aplicativo.

## AC-17 - Uso offline sem autenticação

**Dado** um dispositivo sem conexão com internet,
**quando** o usuário cadastra dados, registra administrações, consulta o
histórico ou gera relatórios,
**então** todas as funcionalidades disponíveis continuam operando normalmente,
**e** nenhuma autenticação, conta ou servidor é solicitado.

**Dado** uma versão de release do aplicativo,
**quando** suas dependências e tráfego de rede são auditados,
**então** somente consultas públicas de catálogo de medicamentos são
identificadas, sem dados pessoais ou de saúde.

## AC-18 - Consulta de catálogo

**Dado** que o usuário pesquisa um medicamento com conexão disponível,
**quando** o catálogo público responde,
**então** sugestões de nome, concentração e forma são exibidas,
**e** nenhum dado da pessoa assistida, registro administrativo ou informação
de saúde é enviado.

**Dado** que o dispositivo está offline ou o catálogo indisponível,
**quando** o usuário pesquisa um medicamento,
**então** sugestões locais continuam disponíveis
**e** o cadastro pode ser concluído normalmente.
