# Beira do Rio — Sistema de Comandas

> Arquivo de contexto do projeto. Lido automaticamente pelo Claude em toda sessão de desenvolvimento. Manter atualizado: decisões novas substituem as antigas.

## Contexto
Sistema de gestão de comandas para o **Restaurante Beira do Rio** (Pedro II, PI). É também o objeto do TCC de **Gabriel Melo Brito** (ADS, IFPI Campus Pedro II) — artigo científico documentando o desenvolvimento com auxílio de IA generativa. Coorientador e desenvolvedor: Odimar (com Claude como par).

**Problema real:** o bar fica na beira de um rio, com escada entre o salão e a cozinha. Gabriel (dono/garçom/gerente) sobe a escada a cada pedido para avisar a cozinheira. O sistema elimina esse deslocamento: garçom lança no celular, cozinha vê numa tela.

**Restrição central de UX:** a cozinheira não tem alfabetização digital. A tela da cozinha é 100% passiva — exibe pedidos em fonte grande, atualiza sozinha, zero interação. Quem opera tudo é o garçom.

- Documentação viva do TCC: vault Obsidian, `PROJETOS/TCC-BarBeiraRio/`
- Cardápio oficial transcrito: `PROJETOS/TCC-BarBeiraRio/02 - Cardápio.md` (seed do banco)
- Prazo: MVP + artigo até ~24/06/2026

## Tecnologia
| Camada | Escolha | Por quê |
|---|---|---|
| Front | React + Vite, PWA (instalável no celular) | rapidez de MVP, app-like sem loja |
| Backend | Supabase (Postgres + Realtime + Auth + RLS) | realtime pronto para a tela da cozinha; SQL puro, sem lock-in |
| Deploy | Vercel (free tier) | CI por git push |
| Infra do bar | Wi-Fi estável; celular do garçom + dispositivo fixo na cozinha (navegador) | |

## Requisitos funcionais
### MVP (semana 1)
- **RF01** Abrir comanda identificada por mesa ou nome do cliente.
- **RF02** Lançar itens do cardápio na comanda (quantidade + observação livre, ex.: "baião de 2" vs "arroz branco").
- **RF03** Tela da cozinha (`/cozinha`): lista pedidos pendentes em tempo real, ordenados por chegada, fonte grande, somente leitura. Exibe apenas itens com `vai_para_cozinha = true` (bebidas não aparecem).
- **RF04** Garçom marca item como entregue → item sai da tela da cozinha.
- **RF05** Fechar comanda exibindo total.
- **RF06** CRUD de cardápio (admin): nome, preço, categoria, flag `vai_para_cozinha`, ativo/inativo.
- **RF07** Autenticação com papéis: `admin` (Gabriel) e `garcom`.

### Fase 2 (semana 2, se MVP estável)
- **RF08** Relatórios: vendas por dia, itens mais vendidos, ticket médio.
- **RF09** Pagamento Pix: QR estático no fechamento. (Gateway Mercado Pago = trabalho futuro, fora do escopo do TCC.)

## Requisitos não funcionais
- **RNF01** PWA instalável; uso com uma mão no celular do garçom.
- **RNF02** Tela da cozinha legível a ~3 m de distância.
- **RNF03** Atualização da cozinha em segundos (Supabase Realtime, sem refresh manual).
- **RNF04** Custo de operação zero (free tiers).
- **RNF05** Funcionar no Wi-Fi do bar; degradar com aviso claro se a conexão cair.

## Modelo de dados (Postgres)
- `profiles` — id (auth.users), nome, papel (`admin` | `garcom`)
- `products` — id, nome, preco, categoria (`porcoes` | `refeicoes` | `bebidas_nao_alcoolicas` | `bebidas_alcoolicas`), vai_para_cozinha, ativo
- `tabs` (comandas) — id, identificacao (mesa/nome), status (`aberta` | `fechada`), aberta_em, fechada_em, total
- `tab_items` — id, tab_id, product_id, quantidade, obs, status (`pendente` | `entregue`), criado_em

## Estrutura de pastas planejada
```
beira-do-rio/
├── CLAUDE.md            # este arquivo
├── docs/                # diário de bordo (insumo do TCC: 1 entrada por marco)
├── supabase/
│   ├── schema.sql       # tabelas + RLS
│   └── seed.sql         # cardápio oficial
└── src/
    ├── lib/supabase.js  # client
    ├── pages/           # Comandas, Cozinha, Cardapio, Relatorios, Login
    ├── components/
    └── hooks/           # useRealtime, useComandas
```

## Convenções
- Commits pequenos com mensagem em PT (`feat: tela da cozinha realtime`).
- Cada marco concluído → entrada em `docs/diario-de-bordo.md`: decisão, alternativa descartada, o que a IA gerou vs. ajuste manual, print.
- Gabriel valida cada entrega via Odimar; decisões de produto são dele (ele defende o TCC).
- Cortar escopo sem dó se o prazo apertar: Pix e relatórios caem primeiro; comandas + cozinha nunca.

## Estado atual
- [x] Tema, escopo, arquitetura e cronograma definidos (vault)
- [x] Cardápio transcrito
- [ ] Conta Supabase criada (Odimar)
- [ ] Scaffold Vite + estrutura inicial
- [ ] schema.sql + seed.sql
- [ ] MVP comandas + cozinha
