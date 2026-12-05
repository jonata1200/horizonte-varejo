<p align="center">
  <img src="Horizonte%20Varejo.Report/StaticResources/RegisteredResources/horizonte-logo.svg" alt="Horizonte Varejo" width="420">
</p>

<h1 align="center">Horizonte Varejo — Painel Comercial</h1>

<p align="center">
  <strong>Projeto pessoal de Business Intelligence desenvolvido por Jonata Jesus</strong><br>
  Analista de Dados · Power BI · DAX · Modelagem Dimensional
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Power%20BI-PBIP-F2C811?logo=powerbi&logoColor=black" alt="Power BI">
  <img src="https://img.shields.io/badge/DAX-87%20medidas-5A9CFF" alt="DAX">
  <img src="https://img.shields.io/badge/Modelagem-Estrela-35C77E" alt="Modelagem estrela">
  <img src="https://img.shields.io/badge/Status-Conclu%C3%ADdo-2CB1A6" alt="Status">
</p>

> **Projeto pessoal de portfólio com dados sintéticos.** A Horizonte Varejo é uma rede fictícia de varejo alimentar. Lojas, produtos, metas e valores foram criados para este estudo de caso e não representam uma empresa ou operação real.

---

## Sobre este projeto

Meu nome é **Jonata Jesus** e sou **analista de dados**. Este é um **projeto pessoal** de Business Intelligence, desenvolvido de ponta a ponta por mim como parte do meu portfólio: partindo de uma base sintética de vendas, construí um painel executivo em **Power BI** capaz de responder às principais perguntas da área comercial de uma rede de supermercados.

O projeto cobre o ciclo **de janeiro a novembro de 2026** e simula uma rede com **12 lojas**, **5 regiões**, **3 formatos de loja**, **32 SKUs**, **6 categorias**, **8 marcas** e **4 canais de venda**.

Fui responsável por todo o ciclo do projeto: definição das perguntas de negócio, preparação da base, modelagem dimensional, escrita das medidas DAX, design do dashboard, documentação e publicação.

Mais do que um dashboard, este projeto reúne:

- **Modelagem dimensional** em estrela, com 6 tabelas e 8 relacionamentos.
- **87 medidas DAX**, incluindo YTD, comparativo com o ano anterior, metas, rankings, narrativa dinâmica e cores condicionais.
- **Design system próprio**, com tema escuro, grid consistente e critérios de acessibilidade.
- **Documentação técnica** e versionamento do relatório em PBIP/TMDL/PBIR.
- **Leitura executiva** orientada a decisão, com plano de ação por loja.

---

## O desafio

Para simular um cenário real de negócio, imaginei a rotina da área comercial de uma rede de supermercados. Todos os meses, essa área precisava responder a quatro perguntas:

| Pergunta de negócio | O que o painel entrega |
|---|---|
| **Como a rede está fechando o ciclo?** | Receita, lucro, margem, meta, atingimento e gap, com leitura dinâmica do período. |
| **Quais lojas puxam o resultado e quais exigem ação?** | Ranking, produtividade por m², dispersão receita × produtividade e detalhe por unidade. |
| **Qual mix sustenta receita e margem?** | Análise por categoria, marca, produto e canal, com participação e rentabilidade. |
| **Onde está o gap e qual o plano?** | Meta × realizado por loja/região, status, pontos de atenção e ação recomendada. |

O painel funciona como a camada de leitura executiva do ERP, com consolidação **D-1** e navegação entre quatro páginas.

---

## O painel

| Visão Executiva | Lojas & Regiões |
|---|---|
| ![Visão Executiva](docs/screenshots/01-visao-executiva.png) | ![Lojas & Regiões](docs/screenshots/02-lojas-regioes.png) |

| Produtos & Categorias | Metas & Performance |
|---|---|
| ![Produtos & Categorias](docs/screenshots/03-produtos-categorias.png) | ![Metas & Performance](docs/screenshots/04-metas-performance.png) |

### As quatro páginas

| Página | Pergunta que responde | Destaques |
|---|---|---|
| **Visão Executiva** | Como a rede está fechando o ciclo? | 4 KPIs, receita realizada vs. meta, receita por região, mapa do Brasil por região, filtro por checkboxes e leitura dinâmica. |
| **Lojas & Regiões** | Quais unidades puxam o resultado? | Ranking, dispersão receita × produtividade, matriz região × formato e detalhe das lojas. |
| **Produtos & Categorias** | Qual mix sustenta receita e margem? | Receita e margem por categoria, receita por marca, matriz categoria × canal e desempenho por produto. |
| **Metas & Performance** | Onde está o gap e qual o plano? | Meta, realizado, gap, atingimento, gauge, gap por loja e plano de ação com **Ação Recomendada**. |

---

## Resultados da base sintética

> Os números abaixo são resultados da base fictícia do projeto. Eles demonstram a análise construída, não representam uma operação real.

**Ciclo 2026 (jan–nov):**

| Indicador | Resultado |
|---|---:|
| Receita | R$ 28,2 mi |
| Lucro bruto | R$ 9,4 mi |
| Margem bruta | 33,3% |
| Meta | R$ 28,4 mi |
| Atingimento | 99,3% |
| Gap | -R$ 193,5 mil |
| Crescimento vs. 2025 | +12,8% |
| Lojas acima da meta | 5 de 12 |

**O que os dados mostram:**

- **Sudeste e Nordeste** concentram cerca de **70% da receita** (R$ 9,97 mi e R$ 9,68 mi, respectivamente).
- **Alimentos** responde por **51,5% da receita**, com o **Arroz Agulhinha 5 kg** liderando isoladamente com **20,0%**.
- **79,7%** da receita ainda vem da **loja física**; os canais digitais (App, Site e WhatsApp) somam **20,3%**.
- **HZ Paulista** é o principal ponto de atenção: **86,4%** da meta e gap de **-R$ 350,6 mil**. Na outra ponta, **HZ Umarizal** atinge **109,8%**.
- A categoria **Eletro** opera com margem negativa de **-6,4%**, puxada pelo **Air Fryer 4 L (-11,3%)** — um alerta de rentabilidade para revisão de preço, custo ou mix.

---

## Como o projeto foi construído

### 1. Entendimento do negócio e definição dos indicadores

Antes de abrir o Power BI, traduzi o problema comercial em perguntas, KPIs e níveis de análise. A partir disso, defini as quatro páginas, os filtros e a granularidade necessária para cada resposta.

### 2. Preparação e qualidade dos dados

A base foi estruturada em CSVs com **90.060 vendas**, **420 metas mensais por loja** e **53.760 linhas de metas alocadas**, além das dimensões de lojas, produtos e calendário. Também validei:

- unicidade dos IDs de venda;
- integridade das chaves de loja, produto e canal;
- cobertura completa das datas no calendário;
- consistência entre receita, quantidade, preço e descontos;
- soma das metas alocadas igual à meta original por loja/mês.

### 3. Modelagem dimensional

Modelei um **star schema** com 6 tabelas e 8 relacionamentos, mantendo os grãos de venda e de meta compatíveis com os filtros do negócio.

```text
                 Calendario
                     │
     Lojas ───── Vendas ───── Produtos
       │            │             │
   MetasAlocadas ───┴───────── Canais
```

Decisões principais:

- **Metas alocadas por canal × produto:** a meta original é mensal por loja. Para que o atingimento continue correto ao filtrar categoria, marca ou canal, distribui a meta pelo mix de receita de 2025 da loja. A soma por loja/mês permanece exatamente igual à meta original — **420 combinações validadas**.
- **Data de corte dinâmica:** o YTD usa a última venda da base, e não o fim do calendário. Assim, dezembro (sem venda) não entra no acumulado.
- **Calendário único:** auto date/time desligado, tabela de datas marcada e colunas técnicas ocultas.
- **Modelo limpo para o usuário:** chaves das fatos ocultas, valores em decimal/currency e relacionamentos simples, sem bidirecionalidade.

### 4. Camada semântica em DAX

Escrevi **87 medidas** organizadas em pastas, cobrindo:

- receita, lucro, margem, volume e preço médio;
- YTD e comparativo com o mesmo período do ano anterior;
- meta, atingimento, gap, status e ação recomendada;
- ranking, participação e produtividade por m²;
- narrativa dinâmica, cores condicionais e textos de período/atualização.

Exemplo de medida YTD ancorada na última venda:

```dax
Receita YTD =
VAR DataCorte = CALCULATE ( MAX ( Vendas[Data] ), REMOVEFILTERS () )
RETURN
    CALCULATE (
        [Receita],
        REMOVEFILTERS ( Calendario ),
        Calendario[Data] >= DATE ( YEAR ( DataCorte ), 1, 1 ),
        Calendario[Data] <= DataCorte
    )
```

### 5. Design e acessibilidade

Criei um design system com canvas **1600 × 900**, tema escuro, grid de 16 px, tipografia hierárquica e uma paleta com significado: verde para receita, âmbar para meta/atenção, azul para comparativos e coral para negativo.

Também cuidei de:

- contraste mínimo de 4,5:1 nos textos de apoio;
- **alt text em todos os visuais**;
- ordem de tabulação única;
- status textual e ação recomendada, para não depender apenas de cor;
- mapa local em TopoJSON, sem dependência de Bing/Azure Maps.

### 6. Documentação e versionamento

O relatório é versionado em **PBIP**, com o modelo em **TMDL** e o layout em **PBIR**. Isso permite revisar mudanças em Git, validar o relatório por linha de comando e manter a documentação próxima do código.

---

## Stack e competências

| Competência | Como aparece neste projeto |
|---|---|
| **Power BI** | Relatório PBIP com 4 páginas, tema próprio e navegação entre visões. |
| **DAX** | 87 medidas para YTD, LY, metas, margem, ranking, narrativa e cores condicionais. |
| **Power Query (M)** | Ingestão dos CSVs com parâmetro de pasta (`PastaDados`). |
| **Modelagem dimensional** | Star schema com 6 tabelas, 8 relacionamentos, calendário marcado e grãos compatíveis. |
| **Design de dashboard** | Grid, tipografia, paleta, componentes, logo e mapa local. |
| **Acessibilidade** | Alt text, tab order, contraste e leitura independente de cor. |
| **Engenharia de BI** | PBIP/TMDL/PBIR, validação, Git/GitHub e documentação técnica. |
| **Análise de negócio** | KPIs, gap, plano de ação e leitura executiva orientada a decisão. |

---

## Estrutura do repositório

```text
horizonte-varejo/
├── Horizonte Varejo.pbip
├── Horizonte Varejo.SemanticModel/   modelo TMDL (6 tabelas, 8 relacionamentos, 87 medidas)
├── Horizonte Varejo.Report/          relatório PBIR (4 páginas, tema, logo, mapa)
├── Data/                             CSVs sintéticos
├── docs/
│   ├── modelo-semantico.md
│   ├── dicionario-dados.md
│   ├── design-system.md
│   └── screenshots/
├── Setup.ps1                         ajusta o caminho dos dados
└── README.md
```

---

## Como abrir o projeto

1. Clone o repositório:

   ```bash
   git clone https://github.com/jonata1200/horizonte-varejo.git
   ```

2. Abra `Horizonte Varejo.pbip` no **Power BI Desktop** (versão de novembro/2026 ou superior).
3. Se o caminho dos dados não existir na sua máquina, execute uma vez:

   ```powershell
   .\Setup.ps1
   ```

4. Clique em **Atualizar agora**.
5. Feche os painéis **Filtros** e **Visualizações** para ver o dashboard em tela cheia.

---

## Documentação e validação

- [Modelo semântico](docs/modelo-semantico.md) — tabelas, relacionamentos, medidas e decisões de modelagem.
- [Dicionário de dados](docs/dicionario-dados.md) — grãos, colunas, regras de negócio e controles de qualidade.
- [Design system](docs/design-system.md) — paleta, tipografia, grid, componentes e acessibilidade.

Validação do relatório:

```bash
powerbi-report-author validate "Horizonte Varejo.pbip"
```

Resultado no ambiente de desenvolvimento: **0 erros** e **2 avisos**, ambos de indisponibilidade temporária do schema remoto. O modelo TMDL importa com **6 tabelas**, **8 relacionamentos** e **87 medidas**.

---

## Aprendizados

- **O grão certo evita retrabalho.** A alocação de metas por canal × produto foi o ponto mais delicado do projeto: sem ela, qualquer filtro de mix distorcia o atingimento.
- **Um bom dashboard começa antes do visual.** Definir as perguntas de negócio e os KPIs primeiro tornou o layout e as medidas muito mais objetivos.
- **Documentar faz parte do produto.** Modelo, dicionário e design system ajudam outra pessoa — ou eu mesmo no futuro — a evoluir o projeto sem perder contexto.

---

## Limitações e próximos passos

**Limitações atuais:**

- Layout otimizado para desktop (1600 × 900), sem versão mobile dedicada.
- O ciclo visual está fixo em 2026; para uso plurianual, o próximo passo é criar um flag `CicloAtual` na tabela calendário e um slicer de período.
- Os dados são sintéticos; RLS e deploy no Power BI Service não fazem parte do escopo atual.

**Próximos passos:**

- Publicar no Power BI Service com atualização agendada e RLS por região/loja.
- Adicionar suporte a múltiplos ciclos e comparativos históricos.
- Criar layout mobile para leitura rápida.
- Automatizar a validação do PBIR em um pipeline de CI.

---

## Sobre mim

Sou **Jonata Jesus**, analista de dados. Este projeto pessoal faz parte do meu portfólio e foi construído para demonstrar, na prática, como conecto **negócio, modelagem, DAX e design** para transformar dados em uma leitura executiva clara.

- GitHub: [github.com/jonata1200](https://github.com/jonata1200)
- Repositório: [jonata1200/horizonte-varejo](https://github.com/jonata1200/horizonte-varejo)

Se este projeto fizer sentido para uma conversa, fique à vontade para me chamar pelo GitHub.

---

<p align="center">
  <sub>Projeto pessoal · Portfólio · Dados sintéticos · Desenvolvido por Jonata Jesus</sub>
</p>
