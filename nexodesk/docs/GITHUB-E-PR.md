# Colocar o projeto no seu GitHub

O ZIP não contém a pasta .git. O repositório interno do Sites não é um repositório na sua conta do GitHub.

1. Entre no GitHub e escolha New repository.
2. Nome: `nexodesk`. Prefira Private enquanto aprende.
3. Não inicialize com README, licença ou .gitignore: os arquivos já estão no pacote.
4. Copie a URL HTTPS que o GitHub mostrar.
5. No terminal dentro da pasta com package.json:

```powershell
git init
git add .
git commit -m "chore: importar base NexoDesk para treinamento"
git branch -M main
```

Se o Git pedir identidade, configure seu nome e e-mail com `git config user.name` e `git config user.email`, depois repita o commit. Esses valores identificam commits, não são senha.

Adicione a URL real do repositório criado (substitua o exemplo):

```powershell
git remote add origin https://github.com/SEU-USUARIO/nexodesk.git
git push -u origin main
```

A autenticação HTTPS será tratada pelo Git Credential Manager quando disponível. Não coloque senha/token dentro da URL nem em arquivos.

## Começar a tarefa

```powershell
git switch -c fix/nex-001-descricao-minima
```

Depois de implementar e testar:

```powershell
git status
git diff
git add app/desk.tsx app/api/desk/route.ts tests/api.test.mjs
git commit -m "fix: validar tamanho minimo da descricao"
git push -u origin fix/nex-001-descricao-minima
```

Adicione também outros arquivos de teste que você realmente criou. No GitHub, abra Compare & pull request com destino main. Preencha o modelo. Envie o link aqui para revisão; não faça merge antes de revisar.

## Atualização do site

Um push para seu GitHub NÃO atualiza automaticamente o GPT Sites atual. Este pacote foi desvinculado do identificador do site para evitar confusão. Primeiro revise o PR. A publicação do código aprovado será uma etapa separada; traga o link/ZIP da revisão para atualizarmos o site com as ferramentas de Sites.
