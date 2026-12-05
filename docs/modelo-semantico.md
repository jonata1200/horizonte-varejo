# Modelo semântico

Modelo estrela em modo **Import**, cultura `pt-BR`, compatibilidade 1606, com **6 tabelas**, **8 relacionamentos** e **87 medidas**. O modelo é versionado em TMDL em `Horizonte Varejo.SemanticModel/definition/`.

---

## 1. Diagrama

```
                         ┌─────────────────────┐
                         │     Calendario      │
                         │  Data (PK)          │
                         │  Ano, Mes, MesAno   │
                         │  Trimestre, DiaSem. │
                         └──────┬───────┬──────┘
                                │       │
┌──────────────────┐   ┌────────▼───┐   │   ┌──────────────────┐
│      Lojas       │1:N│   Vendas   │   │   │     Produtos     │
│  Loja (PK)       ├──►│  Data      │◄──┼───┤  Produto (PK)    │
│  Regiao, UF      │   │  Loja      │   │   │  Categoria       │
│  Estado, Cidade  │   │  Produto   │   │   │  Marca, Preco    │
│  Formato, Area   │   │  Canal     │   │   │  Custo           │
└────────┬─────────┘   │  Quantidade│   │   └──────────────────┘
         │ 1:N         │  Receita   │   │
┌────────▼─────────┐   │  Custo     │   │   ┌──────────────────┐
│  MetasAlocadas   │   └─────┬──────┘   │   │      Canais      │
│  Loja            │         │ N:1      │   │  Canal (PK)      │
│  Data            │         └──────────┼──►│  Loja Fisica     │
│  Canal, Produto  │                    │   │  App, Site,      │
│  MetaBRL         │                    │   │  WhatsApp        │
└──────────────────┘                    │   └──────────────────┘
```

---

## 2. Tabelas

| Tabela | Tipo | Grão | Observação |
|---|---|---|---|
| `Vendas` | Fato | data × loja × produto × canal | 90.060 linhas. Receita, custo e quantidade. |
| `MetasAlocadas` | Fato oculto | mês × loja × canal × produto | 53.760 linhas. Meta mensal distribuída pelo mix de 2025. |
| `Lojas` | Dimensão | loja | 12 lojas, 5 regiões, 3 formatos. |
| `Produtos` | Dimensão | produto/SKU | 32 SKUs, 6 categorias, 8 marcas. |
| `Canais` | Dimensão | canal | Loja Fisica, App, Site, WhatsApp. |
| `Calendario` | Dimensão de tempo | dia | 01/01/2024 a 31/12/2026; tabela de datas marcada. |

### 2.1 Por que `MetasAlocadas` existe

A meta original é mensal por loja. Se essa meta fosse relacionada apenas a `Lojas` e `Calendario`, um filtro de **Categoria**, **Marca** ou **Canal** reduziria a receita, mas não a meta, e o atingimento ficaria errado (por exemplo, 9% ao filtrar Canal = App).

A solução foi distribuir a meta de cada loja/mês pelo **mix de receita de 2025** da loja, no grão canal × produto. A soma das metas alocadas por loja/mês é exatamente igual à meta original (validado para as 420 combinações). Com isso, `Atingimento YTD`, `Gap Meta YTD` e a linha de meta do combo funcionam em qualquer combinação de filtros de loja, canal, categoria, marca e produto.

A alocação é uma decisão de negócio documentada: a meta de mix é baseada no mix histórico de 2025. Ela não representa uma meta oficial por produto, mas permite comparar o mix realizado de 2026 com uma referência consistente.

---

## 3. Relacionamentos

| De | Para | Cardinalidade | Direção | Integridade |
|---|---|---|---|---|
| `Vendas[Data]` | `Calendario[Data]` | N:1 | Simples | assumida |
| `Vendas[Loja]` | `Lojas[Loja]` | N:1 | Simples | assumida |
| `Vendas[Produto]` | `Produtos[Produto]` | N:1 | Simples | assumida |
| `Vendas[Canal]` | `Canais[Canal]` | N:1 | Simples | assumida |
| `MetasAlocadas[Loja]` | `Lojas[Loja]` | N:1 | Simples | assumida |
| `MetasAlocadas[Data]` | `Calendario[Data]` | N:1 | Simples | assumida |
| `MetasAlocadas[Canal]` | `Canais[Canal]` | N:1 | Simples | assumida |
| `MetasAlocadas[Produto]` | `Produtos[Produto]` | N:1 | Simples | assumida |

Não há relacionamentos bidirecionais. A filtragem de dimensões para as duas fatos é suficiente e evita ambiguidade.

---

## 4. Tabela de datas

`Calendario` está marcada como tabela de datas (`dataCategory: Time`) e `Calendario[Data]` é a chave. A tabela cobre **01/01/2024 a 31/12/2026** e oferece:

- `Ano`, `MesNumero`, `MesAno`, `AnoMes`;
- `Trimestre`, `TrimestreNumero`;
- `DiaSemana`, `DiaSemanaNumero`;
- `Mes` (primeiro dia do mês, usado como eixo dos gráficos).

As colunas auxiliares (`MesNumero`, `AnoMes`, `TrimestreNumero`, `DiaSemanaNumero`) estão ocultas e servem apenas para ordenar rótulos.

O **auto date/time foi desligado**. As tabelas automáticas `DateTableTemplate_*` e `LocalDateTable_*` e o relacionamento automático de `Lojas[Abertura]` foram removidos. A `Calendario` é a única dimensão de tempo do modelo.

---

## 5. Camada de medidas

As medidas ficam em `Vendas` e são organizadas por pasta de exibição. Cada medida tem descrição `///` no TMDL, visível no modelo.

| Pasta | Medidas principais |
|---|---|
| `01 Receita` | Receita, Receita LY, Receita YTD, Receita YTD LY, Receita 12M |
| `02 Rentabilidade` | Custo, Lucro Bruto, Lucro YTD, Lucro YTD LY, Crescimento Lucro YTD, Margem %, Margem YTD, Margem YTD LY, Variacao Margem pp, Desconto % |
| `03 Volume` | Itens Vendidos, Itens YTD, Itens YTD LY, Crescimento Itens YTD, Preco Medio, Preco Medio YTD, Preco Medio YTD LY, Crescimento Preco YTD |
| `04 Metas` | Meta, Meta YTD, Meta YTD LY, Crescimento Meta YTD, Atingimento %, Atingimento YTD, Atingimento YTD LY, Variacao Atingimento pp, Gap Meta, Gap Meta YTD, Gap % da Meta, Status Meta, Acao Recomendada |
| `05 Comparativos` | Crescimento YTD, Participacao %, Participacao YTD %, Ranking Loja |
| `06 Rede` | Lojas na Rede, Lojas Acima da Meta, Percentual Lojas Acima, Area Total, Receita por m2, Receita por m2 YTD, Receita por m2 YTD LY, Crescimento Receita m2, Lojas Acima 95, Receita Digital YTD, Participacao Digital YTD |
| `07 Produtos` | SKUs Ativos |
| `08 Apresentação` | Receita do Ciclo, Gap do Ciclo |
| `09 Narrativa` | Nome/participação top 2 regiões, top produto, top categoria, margem/participação Vestuário, formato mais produtivo, top 2 piores lojas, top 2 gap, cores de status/delta, textos dinâmicos e leituras por página |
| `10 Apoio` | Ultima Venda |

### 5.1 Data de corte

O ciclo corrente é definido pela **última venda da base**, não pelo fim do calendário:

```dax
VAR DataCorte = CALCULATE ( MAX ( Vendas[Data] ), REMOVEFILTERS () )
```

Com isso, dezembro/2026 (sem venda) não entra no YTD e o comparativo com 2025 usa exatamente jan–nov.

### 5.2 Receita YTD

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

### 5.3 Receita YTD do ano anterior

```dax
Receita YTD LY =
VAR DataCorte = CALCULATE ( MAX ( Vendas[Data] ), REMOVEFILTERS () )
VAR AnoAnterior = YEAR ( DataCorte ) - 1
RETURN
    CALCULATE (
        [Receita],
        REMOVEFILTERS ( Calendario ),
        Calendario[Data] >= DATE ( AnoAnterior, 1, 1 ),
        Calendario[Data] <= DATE ( AnoAnterior, MONTH ( DataCorte ), DAY ( DataCorte ) )
    )
```

### 5.4 Meta alocada

```dax
Meta = SUM ( MetasAlocadas[MetaBRL] )
```

`Meta YTD` e `Meta YTD LY` usam `[Meta]` com as mesmas janelas de data da receita. Como a alocação existe no grão canal × produto, o filtro de categoria/marca/canal não quebra o atingimento.

### 5.5 Atingimento e status

```dax
Atingimento YTD = DIVIDE ( [Receita YTD], [Meta YTD] )

Status Meta =
VAR Atingimento = [Atingimento YTD]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Atingimento ), "Sem meta",
        Atingimento >= 1, "Acima da meta",
        Atingimento >= 0.98, "No ritmo",
        Atingimento >= 0.96, "Atenção",
        "Crítico"
    )
```

As faixas de status são uma decisão de negócio documentada: 100% é a meta; 98% é a tolerância de ritmo; 96% é o limite de atenção; abaixo disso, a unidade entra no plano de ação.

### 5.6 Narrativa e apresentação

- `Leitura Visao Executiva`, `Leitura Lojas`, `Leitura Produtos` e `Leitura Metas` são medidas de texto que usam `FORMAT`, `CONCATENATEX`, `TOPN` e `ISFILTERED`.
- `Texto Periodo`, `Texto Atualizacao`, `Texto Meta Lojas` e `Texto Pontos Atencao` substituem os antigos textos fixos.
- `Cor Status`, `Cor Crescimento YTD`, `Cor Variacao Margem`, `Cor Gap` etc. devolvem cores semânticas para os deltas.
- `Receita do Ciclo` e `Gap do Ciclo` continuam como medidas de rótulo (milhões/milhares).

---

## 6. Formatação e apresentação

- Moeda: `R$ #,##0` (tabelas, matrizes e eixos) e `R$ #,##0.00` (preço médio).
- Percentuais: `0.0%`.
- Variações: `+0.0%;-0.0%;0.0%`.
- Pontos percentuais: `+0.0 "p.p.";-0.0 "p.p.";0.0 "p.p."`.
- Contagens: `0`; área: `#,##0 "m²"`.
- Medidas de apresentação: `R$ #,##0.0 "mi"` e `R$ #,##0 "mil"`.

---

## 7. Performance e manutenção

- Modo Import com **143.820 linhas** nas duas fatos (90.060 em `Vendas` + 53.760 em `MetasAlocadas`): volume pequeno, sem necessidade de agregações.
- Relacionamentos simples, sem bidirecionalidade, com integridade referencial assumida.
- Medidas YTD usam `REMOVEFILTERS ( Calendario )` apenas na data, preservando filtros de loja, produto e canal.
- `ALLSELECTED` é usado em participação e ranking para respeitar a seleção do usuário.
- Colunas técnicas e de ordenação estão ocultas; chaves das fatos têm `summarizeBy: none`.
- O parâmetro `PastaDados` centraliza o caminho dos CSVs em `expressions.tmdl`; em outra máquina, ajuste o valor em **Transformar dados → Gerenciar parâmetros**.

### Checklist de atualização

1. Atualizar os CSVs em `Data/`.
2. Se necessário, ajustar o parâmetro `PastaDados` em **Transformar dados → Gerenciar parâmetros**.
3. Atualizar o modelo no Power BI Desktop.
4. Validar o relatório com `powerbi-report-author validate`.
5. Conferir os KPIs de controle: receita YTD, meta YTD, gap e atingimento.
