# Supabase & PostgreSQL Architecture - ALEP Observatório RTC

Este diretório contém as definições DDL e políticas de Row Level Security (RLS) para o Supabase:

1. **`schema.sql`**: Contém o schema específico do Observatório Legislativo:
   - `radar_leis_pr`: Mapeamento das leis e regulamentos do Paraná (Lei 21.850, Lei 11.580, RICMS-PR, Paraná Competitivo, etc.)
   - `comparador_setorial`: Matriz de impacto setorial split-view
   - `cclass_trib_rfb`: Catálogo de classificação fiscal RTC / RFB
   - `notas_tecnicas`: Dossiês e pareceres oficiais da Comissão da ALEP
   - **Políticas RLS**: Leitura pública liberada (`FOR SELECT TO public USING (true)`), escrita bloqueada para anônimo (`FOR ALL TO anon USING (false)`).

2. **Integração com P01 (`data_rfc/sql/schema.sql` e `seed.sql`)**:
   - As 44 tabelas brutas da RFB (ncm, nbs, classificacao_tributaria, percentual_reducao, etc.) modeladas no P01 também possuem RLS habilitado com leitura pública liberada.
