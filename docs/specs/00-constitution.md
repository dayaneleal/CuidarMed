# Constituição do produto

## Propósito

O CuidarMed centraliza a rotina de medicamentos de uma pessoa idosa e ajuda o
cuidador a registrar administrações e alterações da farmacoterapia.

## Limites não negociáveis

1. O aplicativo não diagnostica, prescreve, ajusta doses, interpreta exames ou
   recomenda tratamentos.
2. O aplicativo não substitui orientação de médico, farmacêutico ou outro
   profissional de saúde.
3. O aplicativo não deve sugerir que uma decisão clínica é segura apenas porque
   um registro foi concluído.
4. Toda orientação clínica exibida deve ser fornecida pelo usuário ou por uma
   fonte profissional identificada; o aplicativo não deve gerar conteúdo clínico.
5. Alertas são lembretes organizacionais, não alarmes clínicos.
6. O usuário deve poder revisar, corrigir e excluir seus próprios registros.
7. Dados pessoais e de saúde devem ser tratados com minimização, proteção,
   transparência e controle pelo usuário.
8. O MVP não possui autenticação, contas, servidores próprios ou sincronização.
9. O armazenamento, os registros, as notificações e a geração de relatórios
   devem funcionar offline.
10. Consultas públicas de catálogo de medicamentos podem ser realizadas para
    sugerir nomes, concentrações e formas. Essas consultas não enviam dados
    pessoais ou de saúde da pessoa assistida.

## Prioridades

1. Confiabilidade do registro.
2. Clareza sobre o que foi realizado, programado ou alterado.
3. Segurança operacional para o cuidador.
4. Acessibilidade e baixa carga cognitiva.
5. Extensibilidade técnica.

## Linguagem

- Usar termos neutros e compreensíveis.
- Chamar o usuário de "cuidador" ou "responsável", conforme o contexto.
- Diferenciar claramente "programado", "administrado", "não administrado",
  "adiado" e "cancelado".
- Não usar linguagem que atribua eficácia clínica ao medicamento.
- Exibir avisos clínicos somente quando forem dados pelo usuário ou pela
  equipe responsável.

## Decisões de produto

- O MVP é individual: uma pessoa assistida por um ou mais cuidadores.
- O MVP não possui autenticação; o acesso é local ao dispositivo.
- Dados pessoais e de saúde permanecem no dispositivo e não são enviados pela
  rede.
- Funcionalidades essenciais continuam disponíveis sem conexão com internet.
- Consultas de catálogo usam somente o termo pesquisado pelo usuário e devem
  ter fallback local.
- O histórico é append-only: registros anteriores não podem ser sobrescritos.
- Correções são representadas por novos eventos com motivo e autoria.
- O usuário controla exportação, exclusão e recuperação de dados.

## Definição de pronto

Uma funcionalidade só é considerada pronta quando:

- atende aos requisitos associados;
- possui estados de carregamento, vazio, erro e sucesso;
- preserva dados sem perda ou inconsistência;
- possui testes automatizados relevantes;
- é acessível por teclado, leitor de tela e tamanhos de texto;
- não apresenta linguagem clínica indevida;
- possui rastreabilidade até uma regra ou requisito.
