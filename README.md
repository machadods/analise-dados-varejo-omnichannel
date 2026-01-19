# Fashion Retail Omnichannel Analytics

Projeto completo de análise de dados voltado ao varejo de moda, com foco em visão omnichannel, KPIs executivos e apoio à tomada de decisão estratégica.

Este projeto simula um cenário real de empresas de varejo (ex.: lojas físicas e e-commerce), utilizando dados públicos e regras explícitas de negócio para demonstrar capacidade técnica e execução ponta a ponta em Data Analytics.

---

## Objetivo do Projeto

Transformar dados brutos de vendas em informações acionáveis para o negócio, por meio de:

- Modelagem dimensional (Data Warehouse)
- Processos de ETL com SQL
- Análises exploratórias e KPIs de varejo
- Dashboard executivo no Power BI

---

## Principais Perguntas Respondidas

- Qual é a receita total do período?
- Como a receita evolui ao longo do tempo?
- Qual o desempenho por canal (Loja x Ecommerce)?
- Quais são os produtos com maior impacto na receita?
- O mix de produtos é concentrado ou diversificado?

---

## Arquitetura do Projeto

Fonte CSV
-> Staging (PostgreSQL)
-> Modelagem Dimensional (Star Schema)
-> Fato de Vendas + Dimensões
-> Power BI (Dashboard Executivo)

---

## Modelagem de Dados

Modelo em estrela (Star Schema):

### Fato
- `fact_sales`
  - Métricas: receita, custo, quantidade

### Dimensões
- `dim_date` — tempo (ano, mês, dia)
- `dim_product` — produtos
- `dim_customer` — identificador técnico do cliente
- `dim_channel` — canal de venda (Loja / Ecommerce)

> Algumas dimensões e métricas foram simuladas de forma explícita e documentada devido a limitações do dataset público.

---

## Processo de ETL

1. **Staging**
   - Carga do CSV bruto sem alterações
   - Preservação do dado original

2. **Transformação**
   - Criação de chaves analíticas
   - Padronização de datas
   - Tratamento de valores nulos
   - Aplicação de regras de negócio documentadas

3. **Carga**
   - Popular dimensões
   - Popular fato de vendas
   - Garantia de integridade referencial

Scripts disponíveis na pasta `/sql`.

---

## Dashboard (Power BI)

O dashboard foi desenvolvido com foco executivo e contém:

- Receita Total (KPI)
- Receita ao longo do tempo
- Receita por canal (Loja x Ecommerce)
- Top 10 produtos por receita

Arquivo:

fashion-retail-dashboard.pbix

---

## Tecnologias Utilizadas

- PostgreSQL (via Docker)
- SQL
- Power BI
- Docker / Docker Compose
- PowerShell (ambiente Windows)

---

## Limitações e Premissas

- Dataset público sem categoria de produto estruturada
- Canal de venda simulado (Loja / Ecommerce)
- Custo estimado como percentual da receita
- Projeto focado em análise e visualização, não em machine learning

Todas as premissas são explícitas e não ocultam a natureza simulada dos dados.

---

## Próximos Passos (Possíveis Evoluções)

- Inclusão de margem e rentabilidade
- Análise de sazonalidade mais detalhada
- Segmentação de clientes
- Integração com dados reais de múltiplas fontes

---

## Autor

Projeto desenvolvido de forma independente para demonstrar capacidade prática em análise de dados aplicada ao varejo, com foco em execução real, clareza técnica e tomada de decisão orientada a dados.

