# Diário de bordo — TCC Beira do Rio

Registro por marco: decisão tomada, alternativa descartada, IA vs. ajuste manual.

## Marco 1 — Scaffold do projeto (2026-06-13)

- **Decisão:** scaffold com `create-vite@5` (template react), pois `create-vite` mais
  recente exige Node 20+ e o ambiente tem Node 18.20.8. Alternativa descartada:
  atualizar Node agora (deixado para depois, sem urgência).
- Estrutura criada: `src/{lib,pages,components,hooks}`, rotas básicas com
  react-router-dom (`/`, `/cozinha`, `/cardapio`, `/relatorios`, `/login`),
  cliente Supabase em `src/lib/supabase.js` lendo variáveis de ambiente
  (`.env`, com `.env.example` versionado).
- PWA configurado via `vite-plugin-pwa` (manifest básico). Faltam ícones
  `pwa-192x192.png` / `pwa-512x512.png` em `public/` — pendente.
- `schema.sql` e `seed.sql` já existiam prontos (RLS + realtime configurados,
  cardápio completo). Não foram alterados.
- **IA gerou:** todo o scaffold, estrutura de pastas, páginas placeholder,
  config do Vite/PWA. **Ajuste manual:** nenhum até aqui — pendente revisão
  do Gabriel.
