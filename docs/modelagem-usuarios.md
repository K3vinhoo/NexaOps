# Modelagem de usuários

O script `db/001_criar_usuarios.sql` cria as tabelas e os três perfis iniciais. Execute-o uma vez em um banco de desenvolvimento vazio com MySQL 8.4, usando um cliente configurado para UTF-8. O script pressupõe que o banco já foi criado.

```sh
mysql --default-character-set=utf8mb4 -u SEU_USUARIO -p nexaops < db/001_criar_usuarios.sql
```

## Requisitos e decisões para revisão

| Requisito | Tratamento |
| --- | --- |
| RF01 e RN01 | O cadastro tem nome e e-mail obrigatórios. O índice único ignora diferenças de caixa e distingue acentos. A API deve validar o endereço e remover espaços nas pontas antes de gravá-lo ou consultá-lo. |
| RF02 e RNF04 | A coluna `senha_hash` armazena a representação codificada do hash. O serviço Spring deve gerar e verificar o hash com um `PasswordEncoder` e excluir o campo dos DTOs de resposta. A definição da coluna, por si só, não valida o conteúdo do hash. |
| RF03, RN04 e RNF05 | Cada usuário tem um perfil, com referência obrigatória a Administrador, Técnico ou Solicitante entre os perfis iniciais. O padrão é Solicitante. O cadastro deve ignorar qualquer perfil enviado pelo cliente, e a troca de perfil deve exigir autorização administrativa. |
| RF14 e RN08 | Os campos de criação e atualização registram o estado da linha. O histórico de alterações requer registros de auditoria com autor, ação e data. |

A cardinalidade de um perfil por usuário e a comparação de e-mail sem distinção de caixa são decisões propostas para o MVP. Os requisitos ainda precisam definir se um usuário pode acumular perfis, se haverá permissões configuráveis por perfil e como será provisionado o primeiro administrador. A autenticação e a autorização devem ser implementadas no serviço Spring antes de expor operações administrativas.

## Validação do esquema

Em um banco descartável, confirme estes resultados com dados fictícios.

1. Inserir um usuário sem informar o perfil atribui `SOLICITANTE`.
2. Inserir outro usuário com o mesmo e-mail em maiúsculas retorna o erro MySQL 1062.
3. Inserir um usuário com perfil inexistente retorna o erro MySQL 1452.
4. Tentar excluir um perfil em uso retorna o erro MySQL 1451.
