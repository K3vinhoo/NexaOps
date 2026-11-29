
# Requisitos do NexaOps

## 1. Objetivo do sistema

Desenvolver uma plataforma para gestão operacional, centralizando informações sobre usuários, equipamentos, chamados e manutenções.

## 2. Requisitos funcionais (RF)

- RF01 - Permitir o cadastro de usuários.
- RF02 - Permitir autenticação de usuários.
- RF03 - Gerenciar perfis e permissões de acesso.
- RF04 - Permitir o cadastro de equipamentos.
- RF05 - Consultar e atualizar equipamentos.
- RF06 - Permitir a abertura de chamados.
- RF07 - Classificar chamados por prioridade.
- RF08 - Atribuir responsáveis aos chamados.
- RF09 - Acompanhar o status dos chamados.
- RF10 - Registrar manutenções preventivas e corretivas.
- RF11 - Controlar prazos de atendimento (SLA).
- RF12 - Consultar históricos de manutenção.
- RF13 - Apresentar indicadores em um dashboard.
- RF14 - Registrar alterações para auditoria.

## 3. Requisitos não funcionais (RNF)

- RNF01 - Utilizar Java e Spring Boot no back-end.
- RNF02 - Utilizar MySQL como banco de dados.
- RNF03 - Disponibilizar uma API REST.
- RNF04 - Armazenar senhas utilizando hash seguro.
- RNF05 - Garantir a integridade dos dados.
- RNF06 - Disponibilizar uma interface responsiva.
- RNF07 - Versionar o código utilizando Git.
- RNF08 - Documentar os endpoints da API.
- RNF09 - Implementar testes automatizados.

## 4. Regras de negócio (RN)

- RN01 - Cada usuário deverá possuir um e-mail único.
- RN02 - Cada equipamento deverá possuir uma identificação única.
- RN03 - Todo chamado deverá possuir uma prioridade.
- RN04 - Somente usuários autorizados poderão executar ações administrativas.
- RN05 - Todo chamado deverá possuir uma data de abertura.
- RN06 - Um chamado somente poderá ser encerrado mediante registro da resolução.
- RN07 - Chamados que ultrapassarem o prazo de SLA deverão ser identificados como atrasados.
- RN08 - O histórico de alterações deverá ser preservado.

## 5. Perfis de acesso

### Administrador
Gerencia usuários, permissões e configurações.

### Técnico
Atende chamados e registra manutenções.

### Solicitante
Abre e acompanha seus chamados.

## 6. Escopo inicial (MVP)

- Cadastro de usuários.
- Cadastro de equipamentos.
- Abertura de chamados.
- Atualização de status.
- Consulta de registros.

## 7. Evoluções futuras

- Inteligência artificial.
- Notificações automáticas.
- Integrações externas.
- Identificação de equipamentos por QR Code.

## 8. Controle do documento

Versão: 1.0
Status: Inicial - sujeito a revisões.
