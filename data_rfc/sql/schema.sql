-- =============================================================================
-- OBSERVATÓRIO LEGISLATIVO REFORMA TRIBUTÁRIA - ALEP-PR
-- DDL SCHEMA DEFINITIONS (PostgreSQL / Supabase)
-- =============================================================================

CREATE TABLE IF NOT EXISTS "versao_base_dado" (
    "vrbd_id" BIGINT,
    "vrbd_data" TEXT NOT NULL,
    "vrbd_descricao" TEXT NOT NULL,
    "vrbd_versao_base_dado" TEXT,
    PRIMARY KEY ("vrbd_id")
);
ALTER TABLE "versao_base_dado" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_versao_base_dado" ON "versao_base_dado" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "uf" (
    "uf_cd" INTEGER,
    "uf_nome" TEXT NOT NULL,
    "uf_sigla" TEXT NOT NULL,
    PRIMARY KEY ("uf_cd")
);
ALTER TABLE "uf" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_uf" ON "uf" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "unidade_medida" (
    "unmd_id" BIGINT,
    "unmd_sigla" TEXT NOT NULL,
    "unmd_nome" TEXT NOT NULL,
    "unmd_descricao" TEXT NOT NULL,
    "unmd_inicio_vigencia" TEXT NOT NULL,
    "unmd_fim_vigencia" TEXT,
    PRIMARY KEY ("unmd_id")
);
ALTER TABLE "unidade_medida" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_unidade_medida" ON "unidade_medida" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tributo" (
    "tbto_id" BIGINT,
    "tbto_nome" TEXT NOT NULL,
    "tbto_sigla" TEXT NOT NULL,
    "tbto_ente_federativo" TEXT NOT NULL,
    "tbto_inicio_vigencia" TEXT NOT NULL,
    "tbto_fim_vigencia" TEXT,
    PRIMARY KEY ("tbto_id")
);
ALTER TABLE "tributo" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tributo" ON "tributo" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "fundamentacao_legal" (
    "fdlg_id" BIGINT,
    "fdlg_texto" TEXT NOT NULL,
    "fdlg_texto_curto" TEXT NOT NULL,
    "fdlg_referencia_normativa" TEXT NOT NULL,
    "fdlg_inicio_vigencia" TEXT NOT NULL,
    "fdlg_fim_vigencia" TEXT,
    PRIMARY KEY ("fdlg_id")
);
ALTER TABLE "fundamentacao_legal" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_fundamentacao_legal" ON "fundamentacao_legal" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tratamento_tributario" (
    "trtr_id" BIGINT,
    "trtr_descricao" TEXT NOT NULL,
    "trtr_expressao_aliquota" TEXT,
    "trtr_expressao_aliquota_efetiva" TEXT,
    "trtr_expressao_base_calculo" TEXT NOT NULL,
    "trtr_expressao_tributo_calculado" TEXT NOT NULL,
    "trtr_expressao_tributo_devido" TEXT NOT NULL,
    "trtr_expressao_percentual_diferimento" TEXT,
    "trtr_expressao_valor_diferimento" TEXT,
    "trtr_in_incompativel_com_suspensao" INTEGER NOT NULL,
    "trtr_in_exige_grupo_desoneracao" INTEGER NOT NULL,
    "trtr_in_possui_percentual_reducao" INTEGER NOT NULL,
    "trtr_in_possui_ajuste" INTEGER NOT NULL,
    "trtr_in_possui_redutor" INTEGER NOT NULL,
    "trtr_inicio_vigencia" TEXT NOT NULL,
    "trtr_fim_vigencia" TEXT,
    "trtr_in_possui_monofasia" INTEGER NOT NULL,
    PRIMARY KEY ("trtr_id")
);
ALTER TABLE "tratamento_tributario" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tratamento_tributario" ON "tratamento_tributario" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "situacao_tributaria" (
    "sitr_id" BIGINT,
    "sitr_cd" TEXT NOT NULL,
    "sitr_descricao" TEXT NOT NULL,
    "sitr_inicio_vigencia" TEXT NOT NULL,
    "sitr_fim_vigencia" TEXT,
    "sitr_ind_gibscbs" INTEGER NOT NULL,
    "sitr_ind_gibscbsmono" INTEGER NOT NULL,
    "sitr_ind_gred" INTEGER NOT NULL,
    "sitr_ind_gdif" INTEGER NOT NULL,
    "sitr_ind_gtransfcred" INTEGER NOT NULL,
    "sitr_ind_gcredpresibszfm" INTEGER NOT NULL,
    "sitr_ind_gajustecompet" INTEGER NOT NULL,
    PRIMARY KEY ("sitr_id")
);
ALTER TABLE "situacao_tributaria" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_situacao_tributaria" ON "situacao_tributaria" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tomador_especifico" (
    "tmes_id" BIGINT,
    "tmes_nome" TEXT NOT NULL,
    "tmes_inicio_vigencia" TEXT NOT NULL,
    "tmes_fim_vigencia" TEXT,
    PRIMARY KEY ("tmes_id")
);
ALTER TABLE "tomador_especifico" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tomador_especifico" ON "tomador_especifico" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "anexo" (
    "anxo_id" BIGINT,
    "anxo_numero" TEXT,
    "anxo_descricao" TEXT,
    "anxo_numero_item" TEXT,
    "anxo_texto_item" TEXT,
    "anxo_inicio_vigencia" TEXT NOT NULL,
    "anxo_fim_vigencia" TEXT,
    PRIMARY KEY ("anxo_id")
);
ALTER TABLE "anexo" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_anexo" ON "anexo" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "nbs" (
    "nbs_cd" TEXT,
    "nbs_descricao" TEXT NOT NULL,
    "nbs_lc_116" TEXT,
    "nbs_inicio_vigencia" TEXT NOT NULL,
    "nbs_fim_vigencia" TEXT,
    PRIMARY KEY ("nbs_cd")
);
ALTER TABLE "nbs" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_nbs" ON "nbs" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ncm" (
    "ncm_cd" TEXT,
    "ncm_descricao" TEXT NOT NULL,
    "ncm_inicio_vigencia" TEXT NOT NULL,
    "ncm_fim_vigencia" TEXT,
    PRIMARY KEY ("ncm_cd")
);
ALTER TABLE "ncm" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ncm" ON "ncm" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "grupo_ator" (
    "grat_id" BIGINT,
    "grat_descricao" TEXT NOT NULL,
    "grat_inicio_vigencia" TEXT NOT NULL,
    "grat_fim_vigencia" TEXT,
    "grat_ordem" INTEGER NOT NULL,
    PRIMARY KEY ("grat_id")
);
ALTER TABLE "grupo_ator" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_grupo_ator" ON "grupo_ator" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "grupo_dfe" (
    "grdf_id" BIGINT,
    "grdf_descricao" TEXT NOT NULL,
    "grdf_inicio_vigencia" TEXT NOT NULL,
    "grdf_fim_vigencia" TEXT,
    PRIMARY KEY ("grdf_id")
);
ALTER TABLE "grupo_dfe" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_grupo_dfe" ON "grupo_dfe" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "indicador_operacao_ibs_cbs" (
    "ioic_id" BIGINT,
    "ioic_cd" TEXT NOT NULL,
    "ioic_local_incidencia" TEXT NOT NULL,
    "ioic_inicio_vigencia" TEXT NOT NULL,
    "ioic_fim_vigencia" TEXT,
    "ioic_tipo_operacao" TEXT,
    "ioic_cd_local_incidencia" INTEGER,
    "ioic_cd_local_fornecimento_dfe" INTEGER,
    PRIMARY KEY ("ioic_id")
);
ALTER TABLE "indicador_operacao_ibs_cbs" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_indicador_operacao_ibs_cbs" ON "indicador_operacao_ibs_cbs" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "lista_servicos_lc_116" (
    "lslc_cd" TEXT,
    "lslc_descricao" TEXT NOT NULL,
    "lslc_inicio_vigencia" TEXT NOT NULL,
    "lslc_fim_vigencia" TEXT,
    PRIMARY KEY ("lslc_cd")
);
ALTER TABLE "lista_servicos_lc_116" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_lista_servicos_lc_116" ON "lista_servicos_lc_116" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "atividade_simples_nacional" (
    "atsn_id" BIGINT,
    "atsn_ordem" INTEGER NOT NULL,
    "atsn_descricao" TEXT NOT NULL,
    "atsn_anexo_sem_fator_r" TEXT,
    "atsn_anexo_com_fator_r" TEXT,
    "atsn_rotulo" TEXT NOT NULL,
    "atsn_rotulo_curto" TEXT NOT NULL,
    "atsn_cativsn" TEXT,
    "atsn_in_nao_tributavel" INTEGER NOT NULL,
    "atsn_inicio_vigencia" TEXT NOT NULL,
    "atsn_fim_vigencia" TEXT,
    "atsn_in_iss_no_simples" INTEGER NOT NULL,
    "atsn_in_admite_beneficio_municipal" INTEGER NOT NULL,
    PRIMARY KEY ("atsn_id")
);
ALTER TABLE "atividade_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_atividade_simples_nacional" ON "atividade_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "regime_apuracao_simples_nacional" (
    "rasn_id" BIGINT,
    "rasn_cd" TEXT NOT NULL,
    "rasn_descricao" TEXT NOT NULL,
    "rasn_in_calcula_tributos" INTEGER NOT NULL,
    "rasn_in_gera_ibs" INTEGER,
    "rasn_destino_devido" TEXT,
    "rasn_destino_pendente_suspenso" TEXT,
    "rasn_inicio_vigencia" TEXT NOT NULL,
    "rasn_fim_vigencia" TEXT,
    PRIMARY KEY ("rasn_id")
);
ALTER TABLE "regime_apuracao_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_regime_apuracao_simples_nacional" ON "regime_apuracao_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tipo_receita_bruta_simples_nacional" (
    "trbs_id" BIGINT,
    "trbs_cd" INTEGER NOT NULL,
    "trbs_descricao" TEXT NOT NULL,
    "trbs_in_compoe_receita" INTEGER NOT NULL,
    "trbs_in_is_compoe_receita" INTEGER NOT NULL,
    "trbs_fator_receita" NUMERIC(15, 6) NOT NULL,
    "trbs_in_pendente_suspenso" INTEGER NOT NULL,
    "trbs_in_exige_aliquota" INTEGER NOT NULL,
    "trbs_in_vedado_nao_tributavel" INTEGER NOT NULL,
    "trbs_inicio_vigencia" TEXT NOT NULL,
    "trbs_fim_vigencia" TEXT,
    "trbs_vocabulario_regime" TEXT,
    PRIMARY KEY ("trbs_id")
);
ALTER TABLE "tipo_receita_bruta_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tipo_receita_bruta_simples_nacional" ON "tipo_receita_bruta_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "situacao_iss_par_aliquota_simples_nacional" (
    "sipa_id" BIGINT,
    "sipa_campo" TEXT NOT NULL,
    "sipa_valor" INTEGER NOT NULL,
    "sipa_regra" TEXT NOT NULL,
    "sipa_tipo_aliquota" TEXT NOT NULL,
    "sipa_ordem" INTEGER NOT NULL,
    "sipa_inicio_vigencia" TEXT NOT NULL,
    "sipa_fim_vigencia" TEXT,
    PRIMARY KEY ("sipa_id")
);
ALTER TABLE "situacao_iss_par_aliquota_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_situacao_iss_par_aliquota_simples_nacional" ON "situacao_iss_par_aliquota_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "redutor_compra_governamental" (
    "rcgo_id" BIGINT,
    "rcgo_valor" NUMERIC(15, 6) NOT NULL,
    "rcgo_inicio_vigencia" TEXT NOT NULL,
    "rcgo_fim_vigencia" TEXT,
    PRIMARY KEY ("rcgo_id")
);
ALTER TABLE "redutor_compra_governamental" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_redutor_compra_governamental" ON "redutor_compra_governamental" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "transicao_aliquota_compra_gov_simples_nacional" (
    "tacg_id" BIGINT,
    "tacg_fator" NUMERIC(15, 6) NOT NULL,
    "tacg_inicio_vigencia" TEXT NOT NULL,
    "tacg_fim_vigencia" TEXT,
    PRIMARY KEY ("tacg_id")
);
ALTER TABLE "transicao_aliquota_compra_gov_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_transicao_aliquota_compra_gov_simples_nacional" ON "transicao_aliquota_compra_gov_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "transferencia_cbs_ente_gov" (
    "tceg_id" BIGINT,
    "tceg_valor" NUMERIC(15, 6) NOT NULL,
    "tceg_inicio_vigencia" TEXT NOT NULL,
    "tceg_fim_vigencia" TEXT,
    PRIMARY KEY ("tceg_id")
);
ALTER TABLE "transferencia_cbs_ente_gov" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_transferencia_cbs_ente_gov" ON "transferencia_cbs_ente_gov" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "municipio" (
    "muni_cd" INTEGER,
    "muni_uf_cd" INTEGER NOT NULL,
    "muni_nome" TEXT NOT NULL,
    "muni_inicio_vigencia" TEXT NOT NULL,
    "muni_fim_vigencia" TEXT,
    PRIMARY KEY ("muni_cd"),
    FOREIGN KEY ("muni_uf_cd") REFERENCES "uf" ("uf_cd")
);
ALTER TABLE "municipio" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_municipio" ON "municipio" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "classificacao_tributaria" (
    "cltr_id" BIGINT,
    "cltr_cd" TEXT NOT NULL,
    "cltr_descricao" TEXT NOT NULL,
    "cltr_memoria_calculo" TEXT NOT NULL,
    "cltr_in_apropriacao_creditos_adquirentes_cbs" INTEGER,
    "cltr_in_apropriacao_creditos_adquirentes_ibs" INTEGER,
    "cltr_in_credito_presumido_fornecedor" INTEGER,
    "cltr_in_credito_presumido_adquirente" INTEGER,
    "cltr_sitr_id" BIGINT NOT NULL,
    "cltr_tmes_id" BIGINT,
    "cltr_tipo_aliquota" TEXT NOT NULL,
    "cltr_credito_operacao_antecedente" TEXT,
    "cltr_nomenclatura" TEXT,
    "cltr_inicio_vigencia" TEXT NOT NULL,
    "cltr_fim_vigencia" TEXT,
    "cltr_ind_gcredpresoper" INTEGER NOT NULL,
    "cltr_ind_gmonopadrao" INTEGER NOT NULL,
    "cltr_ind_gmonoreten" INTEGER NOT NULL,
    "cltr_ind_gmonoret" INTEGER NOT NULL,
    "cltr_ind_gmonodif" INTEGER NOT NULL,
    "cltr_ind_gestornocred" INTEGER NOT NULL,
    "cltr_anexo" TEXT,
    "cltr_data_atualizacao" TEXT,
    "cltr_tprbsn" INTEGER NOT NULL,
    "cltr_ind_gpbiodiferenca" INTEGER NOT NULL,
    "cltr_tpdoacao" INTEGER NOT NULL,
    PRIMARY KEY ("cltr_id"),
    FOREIGN KEY ("cltr_tmes_id") REFERENCES "tomador_especifico" ("tmes_id"),
    FOREIGN KEY ("cltr_sitr_id") REFERENCES "situacao_tributaria" ("sitr_id")
);
ALTER TABLE "classificacao_tributaria" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_classificacao_tributaria" ON "classificacao_tributaria" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tributo_situacao_tributaria" (
    "trst_id" BIGINT,
    "trst_sitr_id" BIGINT NOT NULL,
    "trst_tbto_id" BIGINT NOT NULL,
    "trst_inicio_vigencia" TEXT NOT NULL,
    "trst_fim_vigencia" TEXT,
    PRIMARY KEY ("trst_id"),
    FOREIGN KEY ("trst_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("trst_sitr_id") REFERENCES "situacao_tributaria" ("sitr_id")
);
ALTER TABLE "tributo_situacao_tributaria" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tributo_situacao_tributaria" ON "tributo_situacao_tributaria" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_referencia" (
    "alre_id" BIGINT,
    "alre_valor" NUMERIC(15, 6) NOT NULL,
    "alre_inicio_vigencia" TEXT NOT NULL,
    "alre_fim_vigencia" TEXT,
    "alre_tbto_id" BIGINT NOT NULL,
    PRIMARY KEY ("alre_id"),
    FOREIGN KEY ("alre_tbto_id") REFERENCES "tributo" ("tbto_id")
);
ALTER TABLE "aliquota_referencia" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_referencia" ON "aliquota_referencia" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ator" (
    "ator_id" BIGINT,
    "ator_descricao" TEXT NOT NULL,
    "ator_grat_id" BIGINT NOT NULL,
    "ator_inicio_vigencia" TEXT NOT NULL,
    "ator_fim_vigencia" TEXT,
    "ator_ordem" INTEGER NOT NULL,
    PRIMARY KEY ("ator_id"),
    FOREIGN KEY ("ator_grat_id") REFERENCES "grupo_ator" ("grat_id")
);
ALTER TABLE "ator" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ator" ON "ator" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tipo_dfe" (
    "tpdf_id" BIGINT,
    "tpdf_sigla" TEXT NOT NULL,
    "tpdf_descricao" TEXT NOT NULL,
    "tpdf_inicio_vigencia" TEXT NOT NULL,
    "tpdf_fim_vigencia" TEXT,
    "tpdf_grdf_id" BIGINT NOT NULL,
    "tpdf_tipo" INTEGER NOT NULL,
    "tpdf_b_permite_ncm_zero" TEXT NOT NULL,
    "tpdf_b_possui_tratamento_calculadora" TEXT NOT NULL,
    PRIMARY KEY ("tpdf_id"),
    FOREIGN KEY ("tpdf_grdf_id") REFERENCES "grupo_dfe" ("grdf_id")
);
ALTER TABLE "tipo_dfe" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tipo_dfe" ON "tipo_dfe" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "enquadramento_regime_simples_nacional" (
    "ersn_id" BIGINT,
    "ersn_vocabulario_regime" TEXT NOT NULL,
    "ersn_crt" INTEGER,
    "ersn_tpregimeibscbs" INTEGER,
    "ersn_opsimpnac" INTEGER,
    "ersn_regapibscbssn" INTEGER,
    "ersn_rasn_id" BIGINT NOT NULL,
    "ersn_inicio_vigencia" TEXT NOT NULL,
    "ersn_fim_vigencia" TEXT,
    PRIMARY KEY ("ersn_id"),
    FOREIGN KEY ("ersn_rasn_id") REFERENCES "regime_apuracao_simples_nacional" ("rasn_id")
);
ALTER TABLE "enquadramento_regime_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_enquadramento_regime_simples_nacional" ON "enquadramento_regime_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_padrao" (
    "alpa_id" BIGINT,
    "alpa_valor" NUMERIC(15, 6) NOT NULL,
    "alpa_muni_cd" INTEGER,
    "alpa_uf_cd" INTEGER,
    "alpa_alre_id" BIGINT NOT NULL,
    "alpa_forma_aplicacao" TEXT NOT NULL,
    "alpa_inicio_vigencia" TEXT NOT NULL,
    "alpa_fim_vigencia" TEXT,
    PRIMARY KEY ("alpa_id"),
    FOREIGN KEY ("alpa_uf_cd") REFERENCES "uf" ("uf_cd"),
    FOREIGN KEY ("alpa_muni_cd") REFERENCES "municipio" ("muni_cd"),
    FOREIGN KEY ("alpa_alre_id") REFERENCES "aliquota_referencia" ("alre_id")
);
ALTER TABLE "aliquota_padrao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_padrao" ON "aliquota_padrao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_valorem" (
    "aadv_id" BIGINT,
    "aadv_valor" NUMERIC(15, 6),
    "aadv_tbto_id" BIGINT NOT NULL,
    "aadv_inicio_vigencia" TEXT NOT NULL,
    "aadv_fim_vigencia" TEXT,
    "aadv_cltr_id" BIGINT,
    PRIMARY KEY ("aadv_id"),
    FOREIGN KEY ("aadv_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("aadv_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "aliquota_ad_valorem" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_valorem" ON "aliquota_ad_valorem" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_rem" (
    "aare_id" BIGINT,
    "aare_valor" NUMERIC(15, 6),
    "aare_unmd_id" BIGINT NOT NULL,
    "aare_tbto_id" BIGINT NOT NULL,
    "aare_inicio_vigencia" TEXT NOT NULL,
    "aare_fim_vigencia" TEXT,
    PRIMARY KEY ("aare_id"),
    FOREIGN KEY ("aare_unmd_id") REFERENCES "unidade_medida" ("unmd_id"),
    FOREIGN KEY ("aare_tbto_id") REFERENCES "tributo" ("tbto_id")
);
ALTER TABLE "aliquota_ad_rem" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_rem" ON "aliquota_ad_rem" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "percentual_reducao" (
    "pere_id" BIGINT,
    "pere_cltr_id" BIGINT NOT NULL,
    "pere_tbto_id" BIGINT NOT NULL,
    "pere_valor" NUMERIC(15, 6) NOT NULL,
    "pere_inicio_vigencia" TEXT NOT NULL,
    "pere_fim_vigencia" TEXT,
    PRIMARY KEY ("pere_id"),
    FOREIGN KEY ("pere_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("pere_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "percentual_reducao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_percentual_reducao" ON "percentual_reducao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ajuste" (
    "ajst_id" BIGINT,
    "ajst_cltr_id" BIGINT NOT NULL,
    "ajst_tbto_id" BIGINT NOT NULL,
    "ajst_valor" NUMERIC(15, 6) NOT NULL,
    "ajst_inicio_vigencia" TEXT NOT NULL,
    "ajst_fim_vigencia" TEXT,
    PRIMARY KEY ("ajst_id"),
    FOREIGN KEY ("ajst_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("ajst_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "ajuste" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ajuste" ON "ajuste" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "redutor" (
    "rdto_id" BIGINT,
    "rdto_cltr_id" BIGINT NOT NULL,
    "rdto_tbto_id" BIGINT NOT NULL,
    "rdto_valor" NUMERIC(15, 6) NOT NULL,
    "rdto_inicio_vigencia" TEXT NOT NULL,
    "rdto_fim_vigencia" TEXT,
    PRIMARY KEY ("rdto_id"),
    FOREIGN KEY ("rdto_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("rdto_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "redutor" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_redutor" ON "redutor" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tratamento_classificacao" (
    "trcl_id" BIGINT,
    "trcl_cltr_id" BIGINT NOT NULL,
    "trcl_trtr_id" BIGINT NOT NULL,
    "trcl_inicio_vigencia" TEXT NOT NULL,
    "trcl_fim_vigencia" TEXT,
    PRIMARY KEY ("trcl_id"),
    FOREIGN KEY ("trcl_trtr_id") REFERENCES "tratamento_tributario" ("trtr_id"),
    FOREIGN KEY ("trcl_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "tratamento_classificacao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tratamento_classificacao" ON "tratamento_classificacao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "fundamentacao_classificacao" (
    "fdcl_id" BIGINT,
    "fdcl_cltr_id" BIGINT NOT NULL,
    "fdcl_fdlg_id" BIGINT NOT NULL,
    "fdcl_inicio_vigencia" TEXT NOT NULL,
    "fdcl_fim_vigencia" TEXT,
    PRIMARY KEY ("fdcl_id"),
    FOREIGN KEY ("fdcl_fdlg_id") REFERENCES "fundamentacao_legal" ("fdlg_id"),
    FOREIGN KEY ("fdcl_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "fundamentacao_classificacao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_fundamentacao_classificacao" ON "fundamentacao_classificacao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "apropriacao_credito_adquirente" (
    "apca_id" BIGINT,
    "apca_fdlg_id" BIGINT,
    "apca_cltr_id" BIGINT NOT NULL,
    "apca_tbto_id" BIGINT NOT NULL,
    "apca_inicio_vigencia" TEXT NOT NULL,
    "apca_fim_vigencia" TEXT,
    PRIMARY KEY ("apca_id"),
    FOREIGN KEY ("apca_tbto_id") REFERENCES "tributo" ("tbto_id"),
    FOREIGN KEY ("apca_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id"),
    FOREIGN KEY ("apca_fdlg_id") REFERENCES "fundamentacao_legal" ("fdlg_id")
);
ALTER TABLE "apropriacao_credito_adquirente" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_apropriacao_credito_adquirente" ON "apropriacao_credito_adquirente" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ncm_aplicavel" (
    "ncma_id" BIGINT,
    "ncma_ncm_cd" TEXT NOT NULL,
    "ncma_cltr_id" BIGINT NOT NULL,
    "ncma_anxo_id" BIGINT,
    "ncma_inicio_vigencia" TEXT NOT NULL,
    "ncma_fim_vigencia" TEXT,
    PRIMARY KEY ("ncma_id"),
    FOREIGN KEY ("ncma_anxo_id") REFERENCES "anexo" ("anxo_id"),
    FOREIGN KEY ("ncma_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "ncm_aplicavel" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ncm_aplicavel" ON "ncm_aplicavel" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "nbs_aplicavel" (
    "nbsa_id" BIGINT,
    "nbsa_nbs_cd" TEXT NOT NULL,
    "nbsa_cltr_id" BIGINT NOT NULL,
    "nbsa_anxo_id" BIGINT,
    "nbsa_inicio_vigencia" TEXT NOT NULL,
    "nbsa_fim_vigencia" TEXT,
    PRIMARY KEY ("nbsa_id"),
    FOREIGN KEY ("nbsa_anxo_id") REFERENCES "anexo" ("anxo_id"),
    FOREIGN KEY ("nbsa_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "nbs_aplicavel" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_nbs_aplicavel" ON "nbs_aplicavel" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "classif_nbs_indop_lc" (
    "cnil_id" BIGINT,
    "cnil_lslc_cd" TEXT NOT NULL,
    "cnil_nbs_cd" TEXT NOT NULL,
    "cnil_ioic_id" BIGINT NOT NULL,
    "cnil_cltr_id" BIGINT NOT NULL,
    "cnil_inicio_vigencia" TEXT NOT NULL,
    "cnil_fim_vigencia" TEXT,
    "cnil_in_ps_onerosa" INTEGER NOT NULL,
    "cnil_in_adq_exterior" INTEGER NOT NULL,
    PRIMARY KEY ("cnil_id"),
    FOREIGN KEY ("cnil_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id"),
    FOREIGN KEY ("cnil_ioic_id") REFERENCES "indicador_operacao_ibs_cbs" ("ioic_id"),
    FOREIGN KEY ("cnil_nbs_cd") REFERENCES "nbs" ("nbs_cd"),
    FOREIGN KEY ("cnil_lslc_cd") REFERENCES "lista_servicos_lc_116" ("lslc_cd")
);
ALTER TABLE "classif_nbs_indop_lc" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_classif_nbs_indop_lc" ON "classif_nbs_indop_lc" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ator_classificacao" (
    "atcl_id" BIGINT,
    "atcl_cltr_id" BIGINT NOT NULL,
    "atcl_ator_id" BIGINT NOT NULL,
    "atcl_in_papel" TEXT NOT NULL,
    "atcl_inicio_vigencia" TEXT NOT NULL,
    "atcl_fim_vigencia" TEXT,
    PRIMARY KEY ("atcl_id"),
    FOREIGN KEY ("atcl_ator_id") REFERENCES "ator" ("ator_id"),
    FOREIGN KEY ("atcl_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "ator_classificacao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ator_classificacao" ON "ator_classificacao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tipo_dfe_classificacao" (
    "tdcl_id" BIGINT,
    "tdcl_cltr_id" BIGINT NOT NULL,
    "tdcl_tpdf_id" BIGINT NOT NULL,
    "tdcl_inicio_vigencia" TEXT NOT NULL,
    "tdcl_fim_vigencia" TEXT,
    PRIMARY KEY ("tdcl_id"),
    FOREIGN KEY ("tdcl_tpdf_id") REFERENCES "tipo_dfe" ("tpdf_id"),
    FOREIGN KEY ("tdcl_cltr_id") REFERENCES "classificacao_tributaria" ("cltr_id")
);
ALTER TABLE "tipo_dfe_classificacao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tipo_dfe_classificacao" ON "tipo_dfe_classificacao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tipo_dfe_atividade_simples_nacional" (
    "tdas_id" BIGINT,
    "tdas_atsn_id" BIGINT NOT NULL,
    "tdas_tpdf_id" BIGINT NOT NULL,
    "tdas_inicio_vigencia" TEXT NOT NULL,
    "tdas_fim_vigencia" TEXT,
    PRIMARY KEY ("tdas_id"),
    FOREIGN KEY ("tdas_tpdf_id") REFERENCES "tipo_dfe" ("tpdf_id"),
    FOREIGN KEY ("tdas_atsn_id") REFERENCES "atividade_simples_nacional" ("atsn_id")
);
ALTER TABLE "tipo_dfe_atividade_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tipo_dfe_atividade_simples_nacional" ON "tipo_dfe_atividade_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "tipo_dfe_calculo_simples_nacional" (
    "tdcs_id" BIGINT,
    "tdcs_tpdf_id" BIGINT NOT NULL,
    "tdcs_inicio_vigencia" TEXT NOT NULL,
    "tdcs_fim_vigencia" TEXT,
    "tdcs_vocabulario_regime" TEXT NOT NULL,
    "tdcs_casas_aliquota_calculo" INTEGER,
    "tdcs_maximo_itens" INTEGER,
    "tdcs_in_admite_is" INTEGER NOT NULL,
    PRIMARY KEY ("tdcs_id"),
    FOREIGN KEY ("tdcs_tpdf_id") REFERENCES "tipo_dfe" ("tpdf_id")
);
ALTER TABLE "tipo_dfe_calculo_simples_nacional" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_tipo_dfe_calculo_simples_nacional" ON "tipo_dfe_calculo_simples_nacional" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_ncm_aplicavel" (
    "encm_id" BIGINT,
    "encm_ncm_cd" TEXT NOT NULL,
    "encm_ncma_id" BIGINT NOT NULL,
    "encm_inicio_vigencia" TEXT NOT NULL,
    "encm_fim_vigencia" TEXT,
    PRIMARY KEY ("encm_id"),
    FOREIGN KEY ("encm_ncma_id") REFERENCES "ncm_aplicavel" ("ncma_id")
);
ALTER TABLE "excecao_ncm_aplicavel" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_ncm_aplicavel" ON "excecao_ncm_aplicavel" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_nbs_aplicavel" (
    "enbs_id" BIGINT,
    "enbs_nbs_cd" TEXT NOT NULL,
    "enbs_nbsa_id" BIGINT NOT NULL,
    "enbs_inicio_vigencia" TEXT NOT NULL,
    "enbs_fim_vigencia" TEXT,
    PRIMARY KEY ("enbs_id"),
    FOREIGN KEY ("enbs_nbsa_id") REFERENCES "nbs_aplicavel" ("nbsa_id")
);
ALTER TABLE "excecao_nbs_aplicavel" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_nbs_aplicavel" ON "excecao_nbs_aplicavel" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_valorem_produto" (
    "aavp_id" BIGINT,
    "aavp_ncm_cd" TEXT NOT NULL,
    "aavp_aadv_id" BIGINT NOT NULL,
    "aavp_inicio_vigencia" TEXT NOT NULL,
    "aavp_fim_vigencia" TEXT,
    PRIMARY KEY ("aavp_id"),
    FOREIGN KEY ("aavp_aadv_id") REFERENCES "aliquota_ad_valorem" ("aadv_id"),
    FOREIGN KEY ("aavp_ncm_cd") REFERENCES "ncm" ("ncm_cd")
);
ALTER TABLE "aliquota_ad_valorem_produto" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_valorem_produto" ON "aliquota_ad_valorem_produto" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_rem_produto" (
    "aarp_id" BIGINT,
    "aarp_ncm_cd" TEXT NOT NULL,
    "aarp_aare_id" BIGINT NOT NULL,
    "aarp_inicio_vigencia" TEXT NOT NULL,
    "aarp_fim_vigencia" TEXT,
    PRIMARY KEY ("aarp_id"),
    FOREIGN KEY ("aarp_aare_id") REFERENCES "aliquota_ad_rem" ("aare_id"),
    FOREIGN KEY ("aarp_ncm_cd") REFERENCES "ncm" ("ncm_cd")
);
ALTER TABLE "aliquota_ad_rem_produto" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_rem_produto" ON "aliquota_ad_rem_produto" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_valorem_servico" (
    "aavs_id" BIGINT,
    "aavs_nbs_cd" TEXT NOT NULL,
    "aavs_aadv_id" BIGINT NOT NULL,
    "aavs_inicio_vigencia" TEXT NOT NULL,
    "aavs_fim_vigencia" TEXT,
    PRIMARY KEY ("aavs_id"),
    FOREIGN KEY ("aavs_aadv_id") REFERENCES "aliquota_ad_valorem" ("aadv_id"),
    FOREIGN KEY ("aavs_nbs_cd") REFERENCES "nbs" ("nbs_cd")
);
ALTER TABLE "aliquota_ad_valorem_servico" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_valorem_servico" ON "aliquota_ad_valorem_servico" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "aliquota_ad_rem_servico" (
    "aars_id" BIGINT,
    "aars_nbs_cd" TEXT NOT NULL,
    "aars_aare_id" BIGINT NOT NULL,
    "aars_inicio_vigencia" TEXT NOT NULL,
    "aars_fim_vigencia" TEXT,
    PRIMARY KEY ("aars_id"),
    FOREIGN KEY ("aars_nbs_cd") REFERENCES "nbs" ("nbs_cd"),
    FOREIGN KEY ("aars_aare_id") REFERENCES "aliquota_ad_rem" ("aare_id")
);
ALTER TABLE "aliquota_ad_rem_servico" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_aliquota_ad_rem_servico" ON "aliquota_ad_rem_servico" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "ator_classificacao_fundamentacao" (
    "atcf_id" BIGINT,
    "atcf_fdlg_id" BIGINT NOT NULL,
    "atcf_atcl_id" BIGINT NOT NULL,
    "atcf_inicio_vigencia" TEXT NOT NULL,
    "atcf_fim_vigencia" TEXT,
    PRIMARY KEY ("atcf_id"),
    FOREIGN KEY ("atcf_atcl_id") REFERENCES "ator_classificacao" ("atcl_id"),
    FOREIGN KEY ("atcf_fdlg_id") REFERENCES "fundamentacao_legal" ("fdlg_id")
);
ALTER TABLE "ator_classificacao_fundamentacao" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_ator_classificacao_fundamentacao" ON "ator_classificacao_fundamentacao" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_ad_valorem_produto" (
    "eavp_id" BIGINT,
    "eavp_ncm_cd" TEXT NOT NULL,
    "eavp_aavp_id" BIGINT NOT NULL,
    "eavp_inicio_vigencia" TEXT NOT NULL,
    "eavp_fim_vigencia" TEXT,
    PRIMARY KEY ("eavp_id"),
    FOREIGN KEY ("eavp_aavp_id") REFERENCES "aliquota_ad_valorem_produto" ("aavp_id"),
    FOREIGN KEY ("eavp_ncm_cd") REFERENCES "ncm" ("ncm_cd")
);
ALTER TABLE "excecao_ad_valorem_produto" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_ad_valorem_produto" ON "excecao_ad_valorem_produto" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_ad_rem_produto" (
    "earp_id" BIGINT,
    "earp_ncm_cd" TEXT NOT NULL,
    "earp_aarp_id" BIGINT NOT NULL,
    "earp_inicio_vigencia" TEXT NOT NULL,
    "earp_fim_vigencia" TEXT,
    PRIMARY KEY ("earp_id"),
    FOREIGN KEY ("earp_aarp_id") REFERENCES "aliquota_ad_rem_produto" ("aarp_id"),
    FOREIGN KEY ("earp_ncm_cd") REFERENCES "ncm" ("ncm_cd")
);
ALTER TABLE "excecao_ad_rem_produto" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_ad_rem_produto" ON "excecao_ad_rem_produto" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_ad_valorem_servico" (
    "eavs_id" BIGINT,
    "eavs_nbs_cd" TEXT NOT NULL,
    "eavs_aavs_id" BIGINT NOT NULL,
    "eavs_inicio_vigencia" TEXT NOT NULL,
    "eavs_fim_vigencia" TEXT,
    PRIMARY KEY ("eavs_id"),
    FOREIGN KEY ("eavs_aavs_id") REFERENCES "aliquota_ad_valorem_servico" ("aavs_id"),
    FOREIGN KEY ("eavs_nbs_cd") REFERENCES "nbs" ("nbs_cd")
);
ALTER TABLE "excecao_ad_valorem_servico" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_ad_valorem_servico" ON "excecao_ad_valorem_servico" FOR SELECT USING (true);

CREATE TABLE IF NOT EXISTS "excecao_ad_rem_servico" (
    "ears_id" BIGINT,
    "ears_nbs_cd" TEXT NOT NULL,
    "ears_aars_id" BIGINT NOT NULL,
    "ears_inicio_vigencia" TEXT NOT NULL,
    "ears_fim_vigencia" TEXT,
    PRIMARY KEY ("ears_id"),
    FOREIGN KEY ("ears_aars_id") REFERENCES "aliquota_ad_rem_servico" ("aars_id"),
    FOREIGN KEY ("ears_nbs_cd") REFERENCES "nbs" ("nbs_cd")
);
ALTER TABLE "excecao_ad_rem_servico" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "allow_public_read_excecao_ad_rem_servico" ON "excecao_ad_rem_servico" FOR SELECT USING (true);

CREATE INDEX IF NOT EXISTS idx_cltr_cd ON "classificacao_tributaria" ("cltr_cd");
CREATE INDEX IF NOT EXISTS idx_cltr_sitr_id ON "classificacao_tributaria" ("cltr_sitr_id");
CREATE INDEX IF NOT EXISTS idx_sitr_cd ON "situacao_tributaria" ("sitr_cd");
CREATE INDEX IF NOT EXISTS idx_pere_cltr_id ON "percentual_reducao" ("pere_cltr_id");
CREATE INDEX IF NOT EXISTS idx_pere_tbto_id ON "percentual_reducao" ("pere_tbto_id");
CREATE INDEX IF NOT EXISTS idx_fdcl_cltr_id ON "fundamentacao_classificacao" ("fdcl_cltr_id");
CREATE INDEX IF NOT EXISTS idx_fdcl_fdlg_id ON "fundamentacao_classificacao" ("fdcl_fdlg_id");
CREATE INDEX IF NOT EXISTS idx_trcl_cltr_id ON "tratamento_classificacao" ("trcl_cltr_id");
CREATE INDEX IF NOT EXISTS idx_trcl_trtr_id ON "tratamento_classificacao" ("trcl_trtr_id");
CREATE INDEX IF NOT EXISTS idx_ncma_cltr_id ON "ncm_aplicavel" ("ncma_cltr_id");
CREATE INDEX IF NOT EXISTS idx_ncma_ncm_cd ON "ncm_aplicavel" ("ncma_ncm_cd");
CREATE INDEX IF NOT EXISTS idx_nbsa_cltr_id ON "nbs_aplicavel" ("nbsa_cltr_id");
CREATE INDEX IF NOT EXISTS idx_cnil_cltr_id ON "classif_nbs_indop_lc" ("cnil_cltr_id");
CREATE INDEX IF NOT EXISTS idx_cnil_nbs_cd ON "classif_nbs_indop_lc" ("cnil_nbs_cd");
CREATE INDEX IF NOT EXISTS idx_cnil_ioic_id ON "classif_nbs_indop_lc" ("cnil_ioic_id");
CREATE INDEX IF NOT EXISTS idx_atcl_cltr_id ON "ator_classificacao" ("atcl_cltr_id");
CREATE INDEX IF NOT EXISTS idx_tdcl_cltr_id ON "tipo_dfe_classificacao" ("tdcl_cltr_id");
CREATE INDEX IF NOT EXISTS idx_muni_uf_cd ON "municipio" ("muni_uf_cd");
CREATE INDEX IF NOT EXISTS idx_aavp_ncm_cd ON "aliquota_ad_valorem_produto" ("aavp_ncm_cd");

