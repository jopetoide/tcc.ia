# Sprint 1 - Estrutura Inicial do TCC da Pizzaria

## Objetivo

Criar a base técnica do sistema para que a turma consiga enxergar o projeto completo antes de entrar em detalhes.

## Entrega desta sprint

1. Visão geral da arquitetura
2. Estrutura inicial de pastas
3. Frontend com páginas e rotas base
4. Backend com camadas principais
5. Banco de dados inicial

## Conceito

Explicação curta:
O sistema funciona em três camadas: navegador, API e banco.

Exemplo no projeto da pizzaria:
O cliente abre o menu no React, o React chama a API Spring Boot e a API busca os dados no SQL Server.

Erro comum:
Misturar tela, regra de negócio e acesso ao banco no mesmo arquivo.

Como corrigir:
Separar páginas, serviços, controladores e repositórios.

## Próximas sprints

- Sprint 2: login e autenticação
- Sprint 3: catálogo de produtos
- Sprint 4: pedido e itens do pedido
- Sprint 5: testes e ajustes finais
