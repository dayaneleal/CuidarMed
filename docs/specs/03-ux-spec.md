# Especificação de UX

## Direção visual

A interface deve seguir o projeto
[`CuidarMed Gestão de Medicamentos`](https://stitch.google.com/projects/527760414846216093)
no Stitch. O design deve transmitir calma, confiança, clareza e simplicidade,
com estética de saúde moderna, acolhedora e altamente legível.

- fundo claro em ciano muito suave;
- cartões em superfícies claras com bordas sutis;
- pouco uso de sombra, reservada a elementos flutuantes;
- tipografia acessível e contraste adequado;
- blocos de cor distintos para estados e categorias;
- ícones acompanhados de texto;
- áreas de toque mínimas de 44 x 44 dp;
- ausência de animações decorativas ou estética hospitalar excessiva.

## Design system do Stitch

### Cores

| Token | Valor | Uso |
|---|---|---|
| `primary` | `#006875` | Ações primárias e identidade |
| `primary-container` | `#3BA5B5` | Destaques e superfícies primárias |
| `secondary` | `#A23954` | Ênfase secundária |
| `secondary-container` | `#FF819C` | Fundos de destaque secundário |
| `tertiary` | `#865300` | Destaques terciários |
| `tertiary-container` | `#CB8A34` | Fundos terciários |
| `surface` | `#EFFCFF` | Fundo geral |
| `surface-container` | `#E0F1F5` | Containers |
| `surface-container-low` | `#E6F7FB` | Cartões leves |
| `surface-container-lowest` | `#FFFFFF` | Superfícies principais |
| `outline` | `#6E797B` | Bordas e divisores |
| `outline-variant` | `#BDC9CB` | Bordas sutis |
| `success` | `#1F7A5C` | Administração registrada |
| `success-container` | `#D3F4E6` | Fundo de sucesso |
| `error` | `#BA1A1A` | Erros e ações destrutivas |
| `error-container` | `#FFDAD6` | Fundo de erro |
| `brand-teal` | `#3BA5B5` | Identidade e ícones |
| `brand-coral` | `#E86F8A` | Destaques coral |
| `brand-amber` | `#E4A048` | Alertas e exceções |

O tema escuro deve usar os tokens correspondentes definidos no Stitch, sem
alterar hierarquia ou significado semântico das cores.

### Tipografia

- títulos e números: `Atkinson Hyperlegible`, peso 700;
- textos e rótulos: `Cabin`, pesos 400 ou 600;
- dados técnicos: `Sono`, peso 500;
- título de tela mobile: 24 px / 30 px;
- título de seção: 20 px / 26 px;
- corpo: 16 px / 24 px;
- corpo secundário: 14 px / 20 px;
- rótulo: 12 px / 16 px.

### Espaçamento e formas

- espaçamentos: 4, 8, 12, 16, 20 e 24 px;
- margem de página: 20 px;
- raio pequeno: 6 px;
- raio padrão: 10 px;
- raio médio: 12 px;
- raio grande: 16 px;
- raio extra grande: 24 px;
- raio de chip: 9999 px;
- cartões principais: 16 px;
- botões e linhas de lista: 12 px;
- chips e pílulas de horário: formato pill.

### Movimento

- mudança de estado: 120 ms, `ease-out`;
- entrada de superfície: 220 ms, curva `cubic-bezier(0.2, 0, 0, 1)`;
- saída de superfície: 150 ms, curva `cubic-bezier(0.3, 0, 1, 1)`;
- não usar movimento decorativo ou pulsante.

### Componentes

- botão primário: preenchido, texto curto e ação direta;
- botão secundário: contorno ou superfície neutra;
- botão com ícone: ícone à esquerda e rótulo visível;
- cartão elevado: usado para resumo ou conteúdo principal;
- cartão de ação: usado para medicamentos e ocorrências;
- chip de ação: usado para filtros e estados;
- tabs horizontais: usadas para filtros e categorias;
- navegação inferior: quatro destinos fixos.

## Navegação

Estrutura principal com quatro destinos:

1. **Hoje**: agenda diária e resumo.
2. **Medicamentos**: cadastro e busca.
3. **Histórico**: eventos e alterações.
4. **Configurações**: perfil, dados, acessibilidade e aviso de uso.

## Telas

### Primeiro acesso

- mensagem de boas-vindas;
- explicação curta de finalidade;
- aviso de que o app não oferece orientação clínica;
- ação para cadastrar pessoa assistida;
- ação secundária para consultar informações.

### Cadastro da pessoa assistida

- nome obrigatório;
- data de nascimento opcional;
- observações opcionais;
- resumo dos dados antes de salvar;
- confirmação de sucesso.

### Hoje

- seletor de data;
- resumo: pendentes, administrados e exceções;
- lista agrupada por período;
- cartão de medicamento com nome, concentração, horário e estado;
- ações: registrar, corrigir e ver detalhes;
- blocos coloridos distintos para pendentes, administrados e exceções;
- ícones coloridos para manhã, tarde, noite e madrugada;
- estado vazio quando não há medicamentos;
- estado sem programação para o dia.

### Lista de medicamentos

- cabeçalho com título e aviso de registro informado pelo cuidador;
- campo de busca acessível;
- filtro entre medicamentos em uso e suspensos;
- cartões com ícone, nome, dose, frequência e instrução;
- ícones diferenciados por medicamento em tons de petróleo, verde, âmbar ou coral;
- ação de adicionar medicamento;
- navegação inferior fixa.

### Detalhes do medicamento

- dados atuais;
- programações;
- status ativo/inativo;
- observações;
- ações de editar e desativar;
- histórico específico.

### Cadastro ou edição de medicamento

- nome obrigatório;
- apresentação, concentração e forma;
- instrução de administração;
- observações;
- seção de programações;
- confirmação antes de desativar;
- aviso de que campos são registros informados pelo usuário.

### Registro de ocorrência

- medicamento e horário previsto;
- opções claras de resultado;
- data e hora reais;
- motivo opcional ou obrigatório para correção;
- observações opcionais;
- revisão antes de confirmar;
- possibilidade de cancelar a ação.

### Histórico

- filtros por período, medicamento e tipo;
- linha do tempo com evento, data, autor e motivo;
- filtros por Todas, Ajuste, Inclusão e Suspensão;
- selo preenchido por tipo de evento;
- indicação visual de correção;
- acesso ao valor anterior e posterior;
- correções exibem valor anterior e valor atual;
- o registro anterior permanece disponível;
- autor, contexto e data em cada item;
- estado vazio e estado de filtro sem resultados.

### Exportação

- seleção de período;
- seleção de conteúdo;
- prévia;
- formato PDF ou texto;
- aviso sobre dados pessoais antes do compartilhamento.

### Configurações

- pessoa assistida;
- notificações;
- tamanho do texto;
- perfil da pessoa assistida com avatar;
- lembretes locais em switch;
- indicação de ampliação do texto até 200%;
- aviso de armazenamento exclusivamente local;
- aviso de uso não clínico;
- exportar dados;
- excluir dados.
- navegação inferior fixa.

## Estados e feedback

- carregamento: indicador discreto com texto.
- vazio: explicação e próxima ação.
- erro: mensagem específica, recuperação possível e sem perda de formulário.
- sucesso: confirmação breve e não intrusiva.
- conflito: informar quando uma ocorrência já foi concluída.
- exclusão: confirmação com consequência explícita.

## Acessibilidade

- áreas de toque mínimas de 44 x 44 dp.
- contraste mínimo WCAG AA.
- rótulos de conteúdo para leitores de tela.
- ordem lógica de foco.
- texto ampliável até 200%.
- não depender exclusivamente de cor.
- mensagens de erro associadas ao campo correspondente.
- suporte a modo de alto contraste do sistema.
- evitar animações essenciais à compreensão.

## Conteúdo obrigatório

O aplicativo deve usar textos como:

- "Registre o que aconteceu. Este app não fornece orientação clínica."
- "Administrado" para uma ação registrada como realizada.
- "Não administrado", "Adiado" e "Cancelado" para exceções.
- "Correção registrada" e "O registro anterior permanece disponível."
- "Os dados ficam neste dispositivo."
- "Excluir todos os dados" com confirmação final.

## Voz e conteúdo

- tom claro, acolhedor, objetivo e respeitoso;
- sem jargão médico complexo, alarmismo ou recomendação clínica;
- sentence case em títulos, botões e rótulos;
- usar `Medicamento`, `Administração`, `Dose` e `Registro`;
- ações com verbos claros, como `Registrar dose` e `Adicionar medicamento`;
- horários em formato 24h;
- datas abreviadas em português, por exemplo `10 dez 2026`.

## Critérios de interface

- Nenhuma ação principal deve exigir mais de três toques após entrar na tela.
- Horário, medicamento e estado devem ser visíveis sem abrir detalhes.
- A edição de uma ocorrência deve exigir confirmação explícita.
- Informações clínicas fornecidas pelo usuário devem ser identificadas como tal.
- O usuário deve conseguir desfazer a navegação sem perder dados não salvos.
