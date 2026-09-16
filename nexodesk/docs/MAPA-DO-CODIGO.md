# Onde trabalhar

| Arquivo/pasta | Função |
| --- | --- |
| app/desk.tsx | Telas, filtros, formulários, chamada à API e mensagens |
| app/api/desk/route.ts | Endpoints GET/POST, autenticação, operações e carga fictícia |
| lib/domain.ts | Catálogo fictício, permissões e transições de status |
| db/schema.ts | Tabelas e índices declarados com Drizzle |
| db/raw.ts | Acesso ao binding D1 |
| drizzle/ | Migrações SQL versionadas |
| app/chatgpt-auth.ts | Integração com identidade ChatGPT |
| app/globals.css | Aparência do sistema |
| tests/domain.test.mjs | Testes das regras de negócio |
| tests/api.test.mjs | Teste integrado da API usando SQLite em memória |
| components/ui/ | Componentes de interface reutilizados |
| build/ e scripts/ | Integração e scripts de desenvolvimento |

Fluxo de abertura: formulário em `desk.tsx` → função `api()` → POST `/api/desk`, action=create → validação → INSERT no banco e evento de histórico → atualização da interface.

Para a NEX-001, procure `description`, `create` e `minLength` nos arquivos. O teste integrado atualmente documenta a aceitação de `erro`; depois da correção, essa expectativa deverá ser substituída por rejeição, usando uma descrição válida para continuar o fluxo completo.

Não edite `node_modules`, `dist` ou os arquivos do banco manualmente para corrigir uma regra. A API precisa validar independentemente da interface: o navegador pode ser contornado.
