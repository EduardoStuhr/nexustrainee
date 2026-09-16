# Comece aqui, Eduardo

Este é o código real da NexoDesk publicada no GPT Sites, exportado do commit f7e11ae3470b03ae52012d001838295469b12f2a. A aplicação e suas regras foram preservadas. O pacote acrescenta instruções, scripts de banco local e testes, e remove a vinculação automática ao site online.

## 1. Instale as ferramentas

- Node.js 24 (o pacote foi validado com Node 24.19.0). Python não é necessário.
- Git para Windows, caso vá usar branches e GitHub.
- VS Code ou outro editor de sua preferência.

Extraia o ZIP com “Extrair tudo”. Abra a pasta `nexodesk` no VS Code e use Terminal > Novo terminal. Rode os comandos na pasta em que aparece `package.json`, não dentro de `app` ou `node_modules`.

No PowerShell:

```powershell
node --version
npm.cmd install --global pnpm@11.25.0
pnpm.cmd install --frozen-lockfile
pnpm.cmd db:local
pnpm.cmd dev --host 127.0.0.1
```

Se a aplicação das migrações perguntar se deve continuar, responda Y. Abra http://127.0.0.1:5173. Mantenha o terminal aberto. Ctrl+C encerra o servidor.

O primeiro acesso usa uma identidade fictícia LOCAL (Seedy), criada pelo componente de desenvolvimento. Não precisa colocar sua senha do ChatGPT. Isso existe apenas no servidor de desenvolvimento em localhost. No GPT Sites, a autenticação continua sendo a conta real do ChatGPT.

Não use `pnpm start` para este primeiro exercício: esse comando é para o Worker compilado e não oferece a sessão de desenvolvimento.

## 2. No próximo dia

```powershell
pnpm.cmd dev --host 127.0.0.1
```

Não reinstale tudo a cada dia. Os dados locais ficam na pasta `.wrangler`. Não apague essa pasta se quiser preservar os chamados. Após novas migrações, execute `pnpm.cmd db:local` novamente.

## 3. Confirme o funcionamento

- Veja os oito chamados iniciais.
- Troque para Ana e abra um chamado.
- Troque para Marina e atribua Lucas.
- Troque para Lucas, inicie o atendimento, registre a solução e conclua.
- Volte para Ana e consulte o resultado.

Os clientes e técnicos iniciais são fictícios. Dados locais e dados do site são separados. Editar seu código não altera o site publicado, e abrir um chamado no site não o insere no banco do seu PC.

## 4. Teste antes de entregar

```powershell
pnpm.cmd test
pnpm.cmd build
```

Os testes da API usam SQLite em memória com um adaptador da interface D1; não acessam a produção. Eles verificam permissões, transições, isolamento e conflitos de versão. Não substituem o teste manual do navegador.

## 5. Sua primeira tarefa

Abra `docs/NEX-001.md`. Não comece alterando código: reproduza o defeito e escreva seu relatório. Depois crie sua branch e investigue os arquivos indicados em `docs/MAPA-DO-CODIGO.md`.

## Problemas comuns

- `pnpm` não reconhecido: feche e abra o terminal após instalar. Use `pnpm.cmd` no PowerShell.
- `no such table: profiles`: pare o servidor, rode `pnpm.cmd db:local` nesta pasta e reinicie.
- Página de autenticação em loop: use exatamente `127.0.0.1:5173`, com `pnpm.cmd dev`. Não use IP da rede ou servidor estático.
- Porta ocupada: feche o outro servidor ou use a porta informada no terminal.
- Instalação falhou: envie a mensagem completa; não apague o lockfile ou troque versões aleatoriamente.

## Observação técnica

O código do site é TypeScript + React + Vinext + D1. O exemplo Python mostrado antes da publicação era uma proposta local anterior. É ESTE pacote TypeScript que corresponde ao sistema em que vamos trabalhar.
