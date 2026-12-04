# Design system

Sistema visual do painel Horizonte Varejo. O objetivo é uma leitura executiva rápida, com hierarquia clara, densidade controlada e consistência entre as quatro páginas.

---

## 1. Princípios

1. **Decisão antes de decoração.** Cada visual responde a uma pergunta de negócio.
2. **Hierarquia em três níveis.** Título da página, leitura do período e detalhe analítico.
3. **Números legíveis.** KPIs grandes, rótulos compactos (`R$ 28,2 mi`, `-R$ 194 mil`) e eixos com poucas casas.
4. **Uma paleta, poucos acentos.** Verde para receita, âmbar para meta/atenção, azul para comparativo, coral para negativo.
5. **Consistência geométrica.** Mesmo grid, mesmo raio, mesmo gutter em todas as páginas.

---

## 2. Paleta

| Token | Hex | Uso |
|---|---|---|
| `page` | `#0A1220` | Fundo do canvas. |
| `sidebar` | `#0D1726` | Fundo da navegação. |
| `card` | `#111E30` | Fundo de cards, gráficos e tabelas. |
| `cardAlt` | `#0E1A2B` | Linha zebrada de tabelas. |
| `raised` | `#16283E` | Estado ativo / destaque sutil. |
| `border` | `#1E2F47` | Borda de cards. |
| `borderSoft` | `#1B2A3E` | Gridlines e divisores. |
| `text` | `#F2F6FC` | Texto primário. |
| `textSecondary` | `#C7D3E2` | Texto de tabelas e eixos. |
| `muted` | `#9DAEC4` | Rótulos e legendas. |
| `muted2` | `#7F93AA` | Subtítulos e cabeçalhos. |
| `muted3` | `#8FA3BA` | Apoio, rodapé e metadados (contraste ≥ 4,5:1 sobre card). |
| `green` | `#35C77E` | Receita, positivo, marca. |
| `teal` | `#2CB1A6` | Lucro, volume e séries secundárias. |
| `blue` | `#5A9CFF` | Comparativos e margem. |
| `amber` | `#F2B544` | Meta, gap e atenção. |
| `coral` | `#F06A5A` | Negativo e crítico. |
| `violet` | `#8B7CF6` | Área / série auxiliar. |

O tema `HorizonteCorporate.json` registra a paleta e os estilos-base. As cores de dados seguem a ordem: verde, azul, teal, âmbar, violeta, coral.

> A cor **não é o único canal**: status tem texto (`Crítico`, `Atenção`, `No ritmo`, `Acima da meta`), deltas têm sinal (+/-) e a ação recomendada é textual.

---

## 3. Tipografia

| Nível | Fonte | Tamanho | Cor |
|---|---|---|---|
| Título da página | Segoe UI Semibold | 21 pt | `text` |
| Subtítulo da página | Segoe UI | 9 pt | `muted` |
| Eyebrow | Segoe UI Semibold | 7,5 pt | `green` |
| KPI | Segoe UI Semibold | 26 pt | `text` |
| Rótulo de KPI | Segoe UI Semibold | 9 pt | `muted2` |
| Delta de KPI | Segoe UI Semibold | 11 pt | cor semântica |
| Título de visual | Segoe UI Semibold | 10 pt | `text` |
| Subtítulo de visual | Segoe UI | 8 pt | `muted2` |
| Leitura do período | Segoe UI | 8,5 pt | `textSecondary` |
| Corpo de tabela | Segoe UI | 8 pt | `textSecondary` |
| Cabeçalho de tabela | Segoe UI Semibold | 8 pt | `muted2` |
| Rótulo de eixo | Segoe UI | 8 pt | `muted3` |
| Rodapé | Segoe UI | 7 pt | `muted3` |

Regras: no máximo dois pesos por bloco; títulos de visual em caixa alta apenas no eyebrow; evitar texto abaixo de 6,5 pt.

---

## 4. Grid e layout

- Canvas **1600 × 900 px**.
- A **Visão Executiva** usa a largura total (conteúdo de 1552 px, x = 24 a 1576), sem sidebar. As demais páginas mantêm sidebar **208 px** e conteúdo **1336 px** (x = 232 a 1568).
- Gutter **16 px**; margem direita **24 px**.
- Raio de card **8 px**; raio de botão **6 px**.
- Linhas principais:
  - Header: 0–98 px.
  - KPIs: 108–210 px (102 px de altura).
  - Leitura do período: 222–268 px (46 px).
  - Linha principal: 280–570 px (290 px) ou 280–600 px (320 px) nas páginas com 12 categorias.
  - Linha inferior: 582–862 px (280 px) ou 612–862 px (250 px).
  - Rodapé: 876 px.

### Componentes

**Sidebar (páginas 2–4)**
- Logo Horizonte Varejo em SVG (176 × 44 px nas páginas internas; 228 × 57 px na Visão Executiva), com tagline “Inteligência comercial”.
- Navegação: quatro itens, 38 px de altura, 46 px de passo; item ativo com barra verde de 3 px e texto branco.
- **Mapa de regiões:** SVG local do Brasil, 176 × 170 px, com as cinco regiões coloridas, usado nas páginas internas.
- **Filtro de região:** lista de cinco regiões sincronizada entre as páginas (`syncGroup: Regiao`).

**Visão Executiva (sem sidebar)**
- Header, KPIs e faixa de leitura partem de x = 24 e ocupam 1552 px.
- Coluna esquerda: **Receita realizada vs. meta** (280–580 px) e **Receita por região** (582–862 px).
- Coluna direita: **mapa do Brasil** (x = 884–1364) com **caixas de seleção de regiões** ao lado (x = 1370–1570).
- As caixas são um slicer `Lojas[Regiao]` em modo lista, com `syncGroup = Regiao`; o mapa é um visual `shapeMap` com TopoJSON local.
- Mini KPI: atingimento do ciclo (card de 160 × 44 px).
- Textos dinâmicos: meta 100% / lojas acima, período analisado e atualização.
- Bloco de período, fonte e responsável.
- Versão e marca de confidencialidade no rodapé.

**Header**
- Eyebrow com ciclo, título e subtítulo.
- Logo no canto direito; sem filtros no cabeçalho da Visão Executiva.
- Linha de atualização e divisor.

**KPI**
- Card de 370 × 102 px na Visão Executiva, barra de acento à esquerda (3 px), rótulo de 8,5–9 pt e valor de 26 pt; delta de 104–144 × 44 px, com largura ajustada ao texto, no canto superior direito.
- Delta no canto superior direito, em card transparente, com rótulo de 8 pt e valor de 11 pt.
- Unidades: milhões para receita/lucro, milhares para gap, 0 casas para contagens e 1 casa para percentuais.
- Cores de delta são medidas (`Cor Crescimento YTD`, `Cor Variacao Margem`, `Cor Gap` etc.), não hex fixos.

**Leitura do período**
- Faixa de 40 px com fundo `#0F1E30` e barra verde à esquerda.
- Texto dinâmico de 8,5 pt, gerado por medida DAX; reage aos filtros.

**Gráficos**
- Título e subtítulo no topo, sem header de visual.
- Fundo `card`, borda `border`, raio 8 px.
- Eixos em 8 pt, gridlines horizontais em `borderSoft`, legenda embaixo ou à direita.
- Rótulos de dados compactos e com unidade explícita.
- Sem labels quando o ponto é denso (dispersão de lojas).
- Dispersão com legenda por formato.

**Tabelas e matrizes**
- Cabeçalho `#0F1C2D`, texto `muted2`, 8 pt semibold.
- Linhas alternadas `card` / `cardAlt`; grid horizontal apenas; padding de 3–4 px.
- Valores numéricos alinhados à direita; total com fundo `#0F1C2D`.
- Colunas com largura customizada para evitar cortes.
- Plano de ação com coluna `Ação Recomendada`.

**Mapa Shape Map**
- TopoJSON local das cinco regiões (IBGE), 72 KB, com propriedades `name` iguais aos valores de `Lojas[Regiao]`.
- Na Visão Executiva, o visual `shapeMap` ocupa a área à direita; a página usa fundo escuro sólido, sem imagem de mapa.
- Fundo transparente; sem dependência de Bing/Azure Maps e sem pop-up de depreciação.
- O mapa mostra a região selecionada em verde claro e as demais em verde escuro; o hover exibe o nome da região e o clique cross-filtra a página. O filtro persistente é feito pelo slicer de caixas ao lado, sincronizado por `syncGroup`.

**Filtros em lista**
- Checkboxes com fundo `#111E30`, borda `#1E2F47` e raio 6 px.
- Seleção múltipla; o filtro de regiões da Visão Executiva usa o item nativo **Selecionar tudo** e abre com todas as regiões marcadas.
- Sincronização por `syncGroup` entre páginas.

---

## 5. Regras de gráfico

| Pergunta | Visual | Regra |
|---|---|---|
| Evolução mensal | Colunas + linha (combo) | Receita em coluna verde; meta em linha tracejada; eixo em milhões. |
| Composição | Donut | Até 4 categorias; rótulo de percentual dentro; centro com total. |
| Ranking | Barra horizontal | Ordenado pela medida; rótulos compactos; eixo de valor oculto. |
| Comparação de categorias | Colunas verticais | Até 6 categorias; rótulos no topo; eixo de valor oculto. |
| Correlação | Dispersão | Poucos pontos; tamanho por área; legenda por formato; sem rótulos quando houver sobreposição. |
| Detalhe | Tabela | Ordenação clara; até 5–6 colunas; total ao final. |
| Metas | Barra de gap + gauge | Gap negativo em âmbar; gauge com meta em 100%. |

Evitar: pizza com muitas fatias, eixos duplos sem necessidade, rótulos de dados em todos os pontos de uma série densa, cores diferentes para a mesma medida entre páginas.

---

## 6. Acessibilidade e legibilidade

- Contraste: texto primário sobre `card`/`page` acima de 7:1; secundário acima de 4,5:1; `muted3` (`#8FA3BA`) acima de 4,5:1 sobre `#111E30`.
- Rótulos do donut em `#0A1220` sobre as fatias coloridas (contraste ≥ 4,5:1).
- **Cor nunca é o único canal:** percentuais, rótulos, status textuais e ação recomendada acompanham as cores.
- Títulos de visual descritivos, não genéricos.
- Fontes mínimas: 6,5 pt apenas em metadados; 8 pt em eixos e tabelas; 9 pt em corpo.
- **Alt text** em todos os visuais; visuais decorativos com alt text vazio.
- **Tab order** único e em ordem de leitura; navegação por último.
- Tabelas com cabeçalho fixo e linhas zebradas.
- O relatório tem 2 avisos de validação, ambos de schema remoto indisponível; não há avisos de textbox decorativa nem de mapa Bing.

---

## 7. O que não usar

- Fundos claros no meio do tema escuro sem hierarquia.
- Verde e âmbar como decoração; eles carregam significado.
- Cards com sombra pesada; o sistema usa borda sutil.
- Gráficos 3D, efeitos de brilho e gradientes fora do padrão.
- Rótulos de dados com números completos em milhões (`R$ 10.214.994`); usar `R$ 10,2 mi`.
- KPIs sem unidade ou sem período.
- Texto justificado ou caixa alta em blocos longos.
- Dependência de um arquivo TopoJSON local para o mapa; se a malha do IBGE mudar, o arquivo precisa ser regenerado.

---

## 8. Manutenção do tema

O tema fica em `Horizonte Varejo.Report/StaticResources/RegisteredResources/HorizonteCorporate.json` e é referenciado em `report.json`. A logo e o mapa local (`brazil-regions.svg`, usado nas demais páginas) ficam em `RegisteredResources`; o TopoJSON do mapa da Visão Executiva fica em `RegisteredResources/brazil-regions.topo.json`.

Checklist antes de publicar:

1. Rodar `powerbi-report-author validate`.
2. Conferir os quatro KPIs de cada página com a base.
3. Verificar se nenhum rótulo foi cortado (nomes longos de loja/produto).
4. Conferir a ordem de tabulação, alt text e links de navegação.
5. Revisar contraste e tamanho mínimo de fonte.
6. Conferir se a seleção de região está sincronizada entre as páginas.
