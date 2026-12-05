![Horizonte Varejo](<Horizonte Varejo.Report/StaticResources/RegisteredResources/horizonte-logo.svg>)

# Horizonte Varejo — Painel Comercial

Painel executivo de uma rede fictícia de varejo alimentar, construído em **Power BI** com modelagem estrela, medidas DAX, metas alocadas por mix, design system próprio e filtros visuais.

O projeto simula o ciclo comercial de uma rede com **12 lojas**, **4 canais** e **32 SKUs**, com dados sintéticos e corte em **30/11/2026**.

> **Dados fictícios:** a Horizonte Varejo não existe. Lojas, gerentes, marcas e valores foram gerados para demonstração. O projeto não representa uma operação real e não deve ser citado como experiência profissional em uma empresa existente.

---

## Prints

| Visão Executiva | Lojas & Regiões |
|---|---|
| ![Visão Executiva](docs/screenshots/01-visao-executiva.png) | ![Lojas & Regiões](docs/screenshots/02-lojas-regioes.png) |

| Produtos & Categorias | Metas & Performance |
|---|---|
| ![Produtos & Categorias](docs/screenshots/03-produtos-categorias.png) | ![Metas & Performance](docs/screenshots/04-metas-performance.png) |

---

## 1. Contexto de negócio

A controladoria comercial precisa responder, todos os meses, a quatro perguntas:

1. **Como a rede está fechando o ciclo?** Receita, lucro, margem e atingimento.
2. **Quais lojas puxam o resultado e quais exigem ação?** Ranking, produtividade por m², atingimento e gap.
3. **Qual mix sustenta receita e margem?** Categorias, marcas, canais e produtos.
4. **Onde está o gap e qual o plano?** Meta x realizado por loja/região, pontos de atenção e ação recomendada.

O painel é a camada de leitura executiva do ERP, com consolidação **D-1** e ciclo de janeiro a novembro de 2026.

---

## 2. Páginas e filtros

| Página | Pergunta de negócio | Principais recursos |
|---|---|---|
| **Visão Executiva** | Como a rede está fechando o ciclo? | 4 KPIs, leitura dinâmica, receita realizada vs. meta, receita por região e mapa do Brasil por região com nome no hover e filtro por caixas de seleção, em tela cheia e sem sidebar. |
| **Lojas & Regiões** | Quais unidades puxam o resultado? | Ranking, dispersão receita x produtividade com legenda por formato, matriz região x formato e detalhe das unidades. |
| **Produtos & Categorias** | Qual mix sustenta receita e margem? | Receita e margem por categoria, receita por marca, matriz categoria x canal e desempenho por produto. |
| **Metas & Performance** | Onde está o gap e qual o plano? | Meta, realizado, gap, atingimento, gauge, gap por loja, pontos de atenção e plano de ação com coluna **Ação Recomendada**. |

### Filtros

- **Mapa do Brasil por região:** visual Shape Map nativo com TopoJSON das cinco regiões; a região selecionada fica em verde claro, as demais em verde escuro, e o nome aparece ao passar o mouse.
- **Filtro por região:** caixas de seleção ao lado do mapa, todas marcadas por padrão; desmarque uma região para filtrar. O mapa também cross-filtra ao clicar em uma região. O filtro de região fica na Visão Executiva; as páginas internas usam os filtros compactos do topo.
- **Filtros compactos em dropdown (páginas internas):** Formato, Cidade, Categoria, Marca e Canal, com rótulos legíveis e menos espaço ocupado.
- **Slicers sincronizados:** Formato (páginas 2 e 4), Cidade (2 e 4), Categoria (3) e Canal (3). A Visão Executiva mantém apenas o filtro de região ao lado do mapa.
- **Narrativa dinâmica:** as frases de leitura são medidas DAX e reagem aos filtros; não há números fixos nos textos.

> O mapa usa um **Shape Map nativo** com TopoJSON local das cinco regiões. Não depende de Bing/Azure e funciona offline. O hover mostra o nome da região; a seleção persistente é feita pelas caixas ao lado. No Power BI, o item **Selecionar tudo** equivale a nenhuma seleção, então o slicer já abre com todas as regiões marcadas.

---

## 3. Modelo de dados

Modelo estrela com **6 tabelas** e **8 relacionamentos**:

```
                 Calendario
                     │
     Lojas ───── Vendas ───── Produtos
       │            │             │
   MetasAlocadas ───┴───────── Canais
```

| Tabela | Tipo | Papel |
|---|---|---|
| `Vendas` | Fato | Receita, custo, quantidade e chaves de loja, produto, canal e data. |
| `MetasAlocadas` | Fato (oculta) | Meta mensal alocada por loja, canal e produto, preservando o total mensal da loja. |
| `Lojas` | Dimensão | Região, UF, estado, cidade, formato, gerente, abertura e área de vendas. |
| `Produtos` | Dimensão | SKU, categoria, marca, preço de tabela e custo unitário. |
| `Canais` | Dimensão | Loja Física, App, Site e WhatsApp. |
| `Calendario` | Dimensão de tempo | Tabela de datas marcada, com ano, mês, trimestre e dia da semana. |

### Decisões de modelagem

- **Metas alocadas por produto e canal:** a meta original é mensal por loja. Para que o atingimento continue correto quando o usuário filtra Categoria, Marca ou Canal, a meta é distribuída pelo mix de receita de 2025 da loja (canal × produto). A soma por loja/mês continua exatamente igual à meta original.
- **YTD ancorado na última venda:** as medidas acumuladas usam `CALCULATE ( MAX ( Vendas[Data] ), REMOVEFILTERS () )` como data de corte.
- **Mesmo período do ano anterior:** `Receita YTD LY` e `Meta YTD LY` usam a mesma data de corte deslocada em um ano.
- **Auto date/time desligado:** a `Calendario` é a única tabela de datas; as tabelas automáticas `DateTableTemplate` e `LocalDateTable` foram removidas.
- **Chaves de fato ocultas:** `Vendas[Data/Loja/Produto/Canal]` e as chaves de `MetasAlocadas` estão ocultas; o usuário usa as dimensões.
- **Dinheiro como `decimal`:** receita, custo, meta e preços usam tipo decimal/currency.
- **Integridade referencial assumida:** os oito relacionamentos têm `relyOnReferentialIntegrity: true`.
- **Medidas de apresentação:** `Receita do Ciclo` e `Gap do Ciclo` existem para rótulos curtos; as medidas-base permanecem em reais.

O modelo tem **87 medidas** em pastas de exibição (`01 Receita` a `10 Apoio`), incluindo medidas de narrativa, cores condicionais, ação recomendada e status visual.

A documentação completa está em [`docs/modelo-semantico.md`](docs/modelo-semantico.md) e [`docs/dicionario-dados.md`](docs/dicionario-dados.md).

---

## 4. Design system

O relatório usa uma linguagem visual corporativa escura, com mapa local, logo própria, narrativa dinâmica e componentes consistentes.

| Elemento | Especificação |
|---|---|
| Canvas | 1600 × 900 px. Todas as páginas usam a largura total (conteúdo de 1552 px, x = 24 a 1576, sem sidebar). |
| Grid | Gutter de 16 px; cards com raio de 8 px; margem de 24 px. |
| Fundo | `#0A1220` (canvas), `#111E30` (cards). |
| Texto | `#F2F6FC` (primário), `#C7D3E2` (secundário), `#9DAEC4` (apoio), `#8FA3BA` (metadados). |
| Acentos | Verde `#35C77E`, azul `#5A9CFF`, teal `#2CB1A6`, âmbar `#F2B544`, coral `#F06A5A`, violeta `#8B7CF6`. |
| Tipografia | Segoe UI / Segoe UI Semibold; título de página 21 pt, KPI 26 pt, títulos de visual 10 pt, corpo 8–9 pt. |
| Componentes | Logo em SVG verde e branco, KPIs com barra de acento e delta, leitura dinâmica, cards de gráfico, tabelas zebradas, mapa local e filtros compactos. |

As regras detalhadas estão em [`docs/design-system.md`](docs/design-system.md).

---

## 5. Como abrir e atualizar

1. Abra `Horizonte Varejo.pbip` no **Power BI Desktop** (versão de novembro/2026 ou superior).
2. Se o caminho dos dados não existir na sua máquina, execute uma vez:

   ```powershell
   .\Setup.ps1
   ```

   O script atualiza o parâmetro `PastaDados` para a pasta `Data` deste projeto.
3. Clique em **Atualizar agora**.
4. Feche os painéis **Filtros** e **Visualizações** para ver o dashboard em tela cheia.

### Estrutura do projeto

```
01 - Horizonte Varejo/
  Horizonte Varejo.pbip
  Horizonte Varejo.SemanticModel/   modelo TMDL (6 tabelas, 8 relacionamentos, 87 medidas)
  Horizonte Varejo.Report/          relatório PBIR (4 páginas, visuais, tema, logo, mapa Shape Map)
  Data/                             CSVs sintéticos (vendas, lojas, produtos, metas, metas alocadas, calendário)
  docs/                             documentação, dicionário, design system e prints
  Setup.ps1                         ajusta o caminho dos CSVs
  README.md
```

---

## 6. Validação

O relatório passa no validador de PBIR:

```bash
powerbi-report-author validate "Horizonte Varejo.pbip"
```

Resultado no ambiente de desenvolvimento: **0 erros** e **2 avisos**, ambos de indisponibilidade temporária do schema remoto (validação de schema pulada). As 16 mensagens de réguas decorativas de 1–2 px foram eliminadas com a substituição por shapes, e o aviso de descontinuação do Bing Maps não aparece mais.

O modelo TMDL importa com **6 tabelas**, **8 relacionamentos** e **87 medidas**.

---

## 7. Histórico de versões

### v2.2.0 — layout final e publicação

- Sidebar removida das páginas internas; conteúdo full-width em todas as páginas.
- Logo grande em verde e branco no canto superior direito de todas as páginas.
- Títulos principais sem barra de rolagem.
- Cards grandes restaurados ao tamanho original; cards pequenos ajustados ao texto.
- Filtros das páginas internas compactados em dropdown para abrir espaço ao logo.
- Mapa Shape Map com regiões verdes, nome no hover e filtro por checkboxes.
- Prints atualizados e projeto publicado como repositório público.

### v2.1.0 — base do portfólio

#### P0

- Metas agora são alocadas por produto e canal; o atingimento, o gap e a linha de meta do combo continuam corretos com qualquer filtro de Categoria, Marca ou Canal.
- Narrativa, período, carimbo de atualização e resumo de lojas acima da meta passaram a ser medidas dinâmicas.
- Números estáticos desatualizados foram removidos; a leitura acompanha os filtros.

#### P1

- Auto date/time desligado; tabelas automáticas e relacionamento extra removidos.
- Chaves de fato e tabela de metas alocadas ocultas.
- Dinheiro migrado para decimal/currency.
- Logo verde e branco, mapa Shape Map e filtros compactos em dropdown.
- 0 alt text → alt text em todos os visuais; tab order único; botões com nome acessível.
- Contraste de metadados/eixos corrigido (`#8FA3BA`) e rótulos do donut em cor escura.
- Status textual e ação recomendada garantem leitura sem depender de cor.
- Slicers sincronizados entre páginas.

#### P2

- Dados mais realistas: HZ Paulista em 86,4% da meta, HZ Ponta Verde em 93,1%, HZ Umarizal em 109,8%, Eletro com margem negativa (-6,4%), Arroz como produto líder (20,0%) e Vinho em 12,0%.
- Scatter com legenda por formato.
- Tabela de plano de ação com coluna **Ação Recomendada**.
- Prints no README, logo em SVG, `Setup.ps1`, `.gitignore` revisado e repositório Git inicializado.

---

## 8. Limitações conhecidas

- O mapa é um **Shape Map nativo** com TopoJSON local das cinco regiões. O hover mostra o nome da região; o clique cross-filtra a página e as caixas de seleção ao lado controlam o filtro de região da Visão Executiva. As páginas internas usam os filtros compactos do topo.
- Os filtros das páginas internas usam dropdowns compactos e sincronizados; o filtro de região da Visão Executiva usa checkboxes.
- Todas as páginas usam layout full-width, sem sidebar; a Visão Executiva não tem mix de canais nem tabela de produtos, com foco na leitura executiva e no mapa por região.
- O layout é desktop 1600 × 900; não há layout mobile dedicado.
- O ciclo é um retrato de 2026: o filtro visual do combo e os textos de ciclo continuam fixos no ano corrente. Para virar um template plurianual, o próximo passo é um flag `CicloAtual` na `Calendario` e um slicer de período.

---

## 9. Competências demonstradas

- Modelagem dimensional em estrela, tabela de datas marcada, oito relacionamentos 1:N e alocação de metas em grão compatível.
- DAX para YTD, comparativo ano anterior, margem, gap, atingimento, ranking, participação, alocação de meta, narrativa dinâmica e cores condicionais.
- Power Query (M) para ingestão de CSVs com parâmetro de pasta.
- Design de dashboard: hierarquia, grid, tipografia, paleta, componentes, logo, mapa local e navegação.
- PBIR/TMDL: autoria versionável, validação, acessibilidade e documentação.

---

## 10. Versão

**v2.2.0** — layout final full-width, logo verde e branco em todas as páginas, cards ajustados e filtros compactos. Publicado em [jonata1200/horizonte-varejo](https://github.com/jonata1200/horizonte-varejo).

- Layout full-width em todas as páginas, sem sidebar; títulos sem rolagem.
- Visão Executiva sem mix de canais e sem tabela de produtos, com dois gráficos à esquerda e mapa do Brasil à direita.
- Mapa do Brasil com Shape Map nativo, regiões verdes, nome no hover e caixas de seleção de região.
- Metas alocadas por loja × mês × canal × produto.
- Auto date/time removido; modelo com 6 tabelas e 8 relacionamentos.
- Narrativa dinâmica, período e atualização dinâmicos.
- Logo Horizonte Varejo em SVG verde e branco, mapa Shape Map por região com hover e filtro de região por checkboxes.
- Filtros compactos em dropdown e sincronização entre páginas.
- Dados com exceções realistas e plano de ação com ação recomendada.
- Prints, Setup.ps1, documentação revisada e repositório Git.
