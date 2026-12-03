# Dicionário de dados

Base sintética da Horizonte Varejo, usada pelo modelo `Horizonte Varejo.SemanticModel`. Os arquivos ficam em `Data/`, com separador `;` e codificação UTF-8.

---

## 1. Visão geral

| Arquivo | Linhas | Grão | Período |
|---|---:|---|---|
| `vendas.csv` | 90.060 | data × loja × produto × canal | 01/01/2024 a 30/11/2026 |
| `metas.csv` | 420 | loja × mês | jan/2024 a nov/2026 |
| `metas_alocadas.csv` | 53.760 | loja × mês × canal × produto | jan/2024 a nov/2026 |
| `lojas.csv` | 12 | loja | cadastro |
| `produtos.csv` | 32 | SKU/produto | cadastro |
| `calendario.csv` | 1.096 | dia | 01/01/2024 a 31/12/2026 |

**Totais da base:** receita de R$ 82.520.819,11; custo de R$ 54.912.787,27; lucro bruto de R$ 27.608.031,84; margem de 33,46%; 6.796.683 itens vendidos.

**Ciclo 2026 (jan–nov):** receita de R$ 28.169.480,82; meta de R$ 28.363.000,00; atingimento de 99,32%; gap de -R$ 193.519,18.

---

## 2. `vendas.csv`

Fato no grão de uma linha por data, loja, produto e canal. Não há identificador de pedido: a linha representa a agregação diária da venda daquele produto naquela loja/canal.

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `ID` | texto | Identificador único da linha (`VD-0000001`). | `VD-0000001` |
| `Data` | data | Data da venda. | `2024-01-01` |
| `Loja` | texto | Chave da loja; relaciona com `Lojas[Loja]`. | `HZ Paulista` |
| `Produto` | texto | Chave do produto; relaciona com `Produtos[Produto]`. | `Arroz Agulhinha 5 kg` |
| `Canal` | texto | Canal de venda; relaciona com `Canais[Canal]`. | `Loja Fisica` |
| `Quantidade` | inteiro | Unidades vendidas na linha. | `54` |
| `ReceitaBRL` | decimal | Receita líquida da linha, já com desconto aplicado. | `1776.60` |
| `CustoBRL` | decimal | Custo do produto vendido na linha. | `1194.77` |

### Regras de negócio

- **Receita líquida:** `ReceitaBRL` é o valor efetivamente praticado; quando há desconto, ele já está embutido. Cerca de 18% das linhas têm desconto sobre o preço de tabela.
- **Custo:** `CustoBRL` é o custo do produto vendido, não a despesa operacional da loja.
- **Margem:** `(ReceitaBRL - CustoBRL) / ReceitaBRL`. A margem é calculada na medida, não persistida.
- **Preço médio:** `ReceitaBRL / Quantidade`; é o preço realizado por item, não o ticket por transação.
- **Canais:** `Loja Fisica`, `App`, `Site` e `WhatsApp`.
- **Integridade:** todas as chaves de loja, produto e canal existem nas dimensões; `ID` é único.

### Exceções de negócio introduzidas na v2

- **HZ Paulista:** 2026 com receita 10% menor; atingimento de 86,4% e gap de -R$ 350.611.
- **HZ Ponta Verde:** 2026 com receita 3% menor; atingimento de 93,1%.
- **HZ Umarizal:** 2026 com receita 8% maior; atingimento de 109,8%.
- **Eletro:** custo 2026 majorado; margem de -6,4% na categoria.
- **Mix de produto:** parte da receita de Vinho Tinto Reserva foi redistribuída para arroz, café e feijão, deixando o mix mais realista para um varejo alimentar (Arroz lidera com 20,0%; Vinho representa 12,0%).

---

## 3. `lojas.csv`

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `Loja` | texto | Nome da unidade; chave da dimensão. | `HZ Paulista` |
| `Regiao` | texto | Região comercial. | `Sudeste` |
| `Cidade` | texto | Cidade da unidade. | `Sao Paulo` |
| `UF` | texto | Unidade federativa. | `SP` |
| `Formato` | texto | Formato de loja: `Supermercado`, `Hipermercado` ou `Express`. | `Supermercado` |
| `Gerente` | texto | Gerente responsável pela unidade. | `Renata Alves` |
| `Abertura` | data | Data de inauguração. | `1998-03-14` |
| `AreaM2` | inteiro | Área de vendas em metros quadrados. | `2400` |

A dimensão `Lojas` também possui a coluna calculada `Estado`, que traduz a UF para o nome completo usado no mapa (`São Paulo`, `Rio de Janeiro`, `Ceará` etc.) e tem categoria de dados `StateOrProvince`.

**Rede:** 12 lojas, 5 regiões, 3 formatos e 23.750 m² de área de vendas.

---

## 4. `produtos.csv`

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `SKU` | texto | Código interno do produto. | `ALI-001` |
| `Produto` | texto | Nome comercial; chave da dimensão. | `Arroz Agulhinha 5 kg` |
| `Categoria` | texto | Categoria comercial. | `Alimentos` |
| `Marca` | texto | Marca do produto. | `Aurora` |
| `PrecoUnitario` | decimal | Preço de tabela por unidade. | `32.90` |
| `CustoUnitario` | decimal | Custo unitário de referência (oculto no modelo). | `22.37` |

**Portfólio:** 32 SKUs, 6 categorias e 8 marcas.

| Categoria | SKUs | Receita acumulada | Margem |
|---|---:|---:|---:|
| Alimentos | 8 | R$ 38.965.482,67 | 31,15% |
| Bebidas | 6 | R$ 25.496.987,37 | 36,18% |
| Higiene | 6 | R$ 9.992.647,19 | 34,18% |
| Limpeza | 6 | R$ 6.625.002,24 | 35,35% |
| Eletro | 3 | R$ 744.143,10 | 19,68% |
| Vestuário | 3 | R$ 696.556,54 | 49,15% |

**Top produtos 2026:** Arroz (20,0%), Café (12,2%), Vinho (12,0%), Feijão (5,4%), Suco de Uva (4,9%), Fralda (4,8%), Óleo (4,2%), Energético (3,9%).

---

## 5. `metas.csv`

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `Loja` | texto | Loja da meta; relaciona com `Lojas[Loja]`. | `HZ Paulista` |
| `Data` | data | Primeiro dia do mês de referência. | `2024-01-01` |
| `MetaBRL` | decimal | Meta de receita mensal da loja. | `133000.00` |

**Cobertura:** 12 lojas × 35 meses = 420 linhas. A meta é mensal e não é redistribuída por dia. O atingimento acumulado compara a receita YTD com a soma das metas do mesmo período.

**Total de metas:** R$ 82.738.000,00.

---

## 6. `metas_alocadas.csv`

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `Loja` | texto | Loja da meta; relaciona com `Lojas[Loja]`. | `HZ Paulista` |
| `Data` | data | Primeiro dia do mês de referência. | `2024-01-01` |
| `Canal` | texto | Canal da alocação; relaciona com `Canais[Canal]`. | `App` |
| `Produto` | texto | Produto da alocação; relaciona com `Produtos[Produto]`. | `Arroz Agulhinha 5 kg` |
| `MetaBRL` | decimal | Parcela da meta mensal da loja. | `563.20` |

A alocação distribui a meta mensal de cada loja pelo mix de receita de 2025 da loja no grão canal × produto. A soma das parcelas por loja/mês é exatamente igual à `metas.csv` (420 combinações validadas, diferença zero). Isso permite que o atingimento permaneça correto quando o usuário filtra Categoria, Marca ou Canal.

---

## 7. `calendario.csv`

| Coluna | Tipo | Descrição | Exemplo |
|---|---|---|---|
| `Data` | data | Data completa; chave da tabela de datas. | `2024-01-01` |
| `Ano` | inteiro | Ano. | `2024` |
| `MesNumero` | inteiro | Mês (1–12). Oculto. | `1` |
| `MesAno` | texto | Rótulo curto do mês. | `jan/24` |
| `AnoMes` | inteiro | Chave AAAAMM para ordenação. Oculto. | `202401` |
| `Trimestre` | texto | Trimestre. | `T1` |
| `TrimestreNumero` | inteiro | Ordenação do trimestre. Oculto. | `1` |
| `DiaSemana` | texto | Dia da semana abreviado. | `seg` |
| `DiaSemanaNumero` | inteiro | Ordenação do dia da semana. Oculto. | `1` |
| `Mes` | data | Primeiro dia do mês, usado como eixo temporal. | `2024-01-01` |

A tabela é marcada como **tabela de datas** (`dataCategory: Time`) e a coluna `Data` é a chave. As colunas ocultas existem para ordenar rótulos, não para o usuário final.

---

## 8. Controles de qualidade

| Verificação | Resultado |
|---|---|
| `ID` único em `vendas.csv` | 90.060 IDs, sem duplicidade. |
| Chaves de loja/produto/canal | 100% presentes nas dimensões. |
| Datas de venda dentro do calendário | 100% cobertas. |
| Metas por loja/mês | 12 × 35 = 420 combinações completas. |
| Alocação de metas | 53.760 linhas; soma por loja/mês igual à meta original. |
| Área de vendas | 23.750 m² somados; nenhuma loja sem área. |
| Receita x quantidade | `ReceitaBRL / Quantidade` consistente com o preço de tabela e descontos. |

O modelo aplica `summarizeBy: none` nas chaves e nas colunas de data, oculta as chaves das fatos e usa `decimal`/currency para valores monetários.
