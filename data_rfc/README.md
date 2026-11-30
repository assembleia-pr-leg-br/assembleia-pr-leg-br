# Schema RTC - Engenharia Reversa Receita Federal (LC 214/2025)
Fonte: Calculadora RTC Regime Regular e Simples Nacional (RFB/Serpro V0074).
1. cClassTrib: classificacao_tributaria (202 reg) chave primária cltr_id e código cltr_cd.
2. CST: situacao_tributaria (25 reg) e tributo_situacao_tributaria (61 reg) por tributo.
3. Alíquotas e Reduções: percentual_reducao (519 reg: 0% a 100%), aliquota_ad_valorem/ad_rem.
4. Regimes Diferenciados: tratamento_tributario (43 reg com fórmulas de BC e tributo devido).
5. Fundamentação Legal: fundamentacao_legal (202 artigos/itens LC 214/2025) e anexo (821 reg).
6. Simples Nacional: atividade_simples_nacional (15 reg), enquadramento_regime e regras ISS.
7. Nomenclaturas: ncm (15.162 reg), nbs (1.237 reg), classif_nbs_indop_lc (3.280 reg), municipios.
8. Lacunas Oficiais: 11 tabelas vazias (ajuste, aliquota_padrao, redutor) detalhadas em lacunas.json.
