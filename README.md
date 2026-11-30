# NexoDesk

Laboratório de engenharia de software que simula a operação de uma assistência técnica. O fluxo passa pela abertura, atribuição, execução e conclusão de chamados, com dados e perfis fictícios.

## Stack

TypeScript, React, Vinext e Drizzle sobre SQLite/D1. Os testes de API usam SQLite em memória.

## Executar localmente

Use Node.js 24 e pnpm 11.25.0.

```bash
cd nexodesk
pnpm install --frozen-lockfile
pnpm db:local
pnpm dev --host 127.0.0.1
```

Abra [127.0.0.1:5173](http://127.0.0.1:5173). Na mesma pasta, rode `pnpm test` para executar os testes e `pnpm build` para gerar o build.

- [Guia de instalação e exercício inicial](nexodesk/LEIA-ME-PRIMEIRO.md)
- [Mapa do código](nexodesk/docs/MAPA-DO-CODIGO.md)
- [Primeira tarefa do laboratório](nexodesk/docs/NEX-001.md)
