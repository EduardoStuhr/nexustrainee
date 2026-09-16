# Repositórios e clientes

Não existe uma regra de um repositório por cliente. A organização depende do que é entregue.

| Modelo de negócio | Organização possível |
| --- | --- |
| Um produto vendido a muitos clientes | Repositório do produto, clientes nos dados e configurações |
| Projetos sob medida independentes | Repositório por projeto; às vezes por cliente |
| Produto grande com serviços independentes | Vários repositórios ou monorepo, conforme a equipe |

## Nossa escolha

Empresa de software: NexoDesk. Produto: NexoDesk Service Desk. Cliente da NexoDesk: Atlas Assistência Técnica. Empresas atendidas pela Atlas: Mercado Aurora, Escritório Horizonte e Escola Caminhos.

Um repositório chamado `nexodesk` contém frontend, API, esquema do banco, testes e documentos. Não vamos copiar o código para cada empresa atendida. Uma correção de validação pertence ao produto e beneficia os fluxos que usam essa regra.

A versão atual é um laboratório: cada usuário ChatGPT possui uma cópia isolada da operação, e alterna personagens simulados. Ela não é ainda um SaaS com organizações, convites e logins independentes. Para atender várias assistências reais, uma futura tarefa seria modelar organizações/tenants, usuários e vínculos, além de políticas de autorização.

## Rotina

1. Receber uma issue com contexto e critérios de aceite.
2. Reproduzir e investigar.
3. Criar uma branch curta por tarefa.
4. Implementar e testar localmente.
5. Abrir pull request explicando problema, solução e evidências.
6. Revisar, ajustar e só então integrar à main.
7. Publicar por um processo separado, com verificação do resultado.

`main` representa o código integrado. Não crie uma branch permanente para cada cliente. Use configuração quando a diferença for de dados/comportamento configurável; projetos realmente independentes podem ter repositórios separados.
