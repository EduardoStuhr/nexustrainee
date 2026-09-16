# NexoDesk — código para desenvolvimento

**Comece por [LEIA-ME-PRIMEIRO.md](LEIA-ME-PRIMEIRO.md).**

Sistema da Atlas Assistência Técnica, usado como laboratório de engenharia de software. Código da versão publicada no GPT Sites com preparação adicional para desenvolvimento local no Windows.

- [Instalação e execução](LEIA-ME-PRIMEIRO.md)
- [Como organizamos repositórios e clientes](docs/ORGANIZACAO-DA-EMPRESA.md)
- [Mapa do código](docs/MAPA-DO-CODIGO.md)
- [Sua primeira issue: NEX-001](docs/NEX-001.md)
- [GitHub, branches e pull requests](docs/GITHUB-E-PR.md)

Stack: TypeScript, React, Vinext, D1/SQLite e Drizzle. Node 24 recomendado. Dados e pessoas fictícios; perfis simulados. Catálogo fixo de clientes e técnicos. Sem e-mails, anexos ou contas externas independentes.

Aplicação exportada do commit `f7e11ae3470b03ae52012d001838295469b12f2a`. Arquivos da aplicação preservados; adicionados documentação, scripts locais e comandos de testes. O vínculo de publicação foi removido da cópia local. Não inclui banco de produção, credenciais, dependências instaladas ou artefatos compilados.

## Comandos

```powershell
pnpm.cmd install --frozen-lockfile
pnpm.cmd db:local
pnpm.cmd dev --host 127.0.0.1
pnpm.cmd test
pnpm.cmd build
```

A NEX-001 permanece pendente propositalmente. As verificações atuais registram o comportamento da versão inicial; ajuste os testes junto com sua solução.
