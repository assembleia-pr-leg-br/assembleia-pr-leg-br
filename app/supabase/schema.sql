-- ==============================================================================
-- OBSERVATÓRIO LEGISLATIVO DA REFORMA TRIBUTÁRIA - ALEP/PR
-- PACOTE 04: SCHEMA SQL & POLICIES RLS (SUPABASE POSTGRESQL)
-- 
-- Regras Fundamentais de Segurança:
-- 1. Leitura PÚBLICA (anon e authenticated role tem SELECT liberado).
-- 2. Escrita BLOQUEADA para anon (INSERT, UPDATE, DELETE somente via service_role ou auth admin).
-- ==============================================================================

-- Extensões necessárias
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- ------------------------------------------------------------------------------
-- 1. TABELA: radar_leis_pr (Radar de Leis do Paraná e Alinhamento RTC)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.radar_leis_pr (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    numero_lei VARCHAR(50) NOT NULL,
    ano INTEGER NOT NULL,
    tipo VARCHAR(50) NOT NULL DEFAULT 'Lei Ordinária', -- Lei Ordinária, Lei Complementar, Decreto, etc.
    ementa TEXT NOT NULL,
    setor_impactado VARCHAR(100) NOT NULL,
    status_vigencia VARCHAR(50) NOT NULL DEFAULT 'Vigente', -- Vigente, Revogada, Em Transição
    dispositivo_afetado TEXT, -- Ex: Art. 14 do RICMS-PR, Alíquota modal 19,5%
    impacto_rtc_classificacao VARCHAR(50) NOT NULL, -- 'Impacto Direto', 'Impacto Indireto', 'Revogação Necessária', 'Manutenção'
    analise_tecnica TEXT NOT NULL,
    data_publicacao DATE,
    link_legislativo TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para busca ágil
CREATE INDEX IF NOT EXISTS idx_radar_leis_setor ON public.radar_leis_pr(setor_impactado);
CREATE INDEX IF NOT EXISTS idx_radar_leis_ano ON public.radar_leis_pr(ano);
CREATE INDEX IF NOT EXISTS idx_radar_leis_impacto ON public.radar_leis_pr(impacto_rtc_classificacao);

-- ------------------------------------------------------------------------------
-- 2. TABELA: cclass_trib_rfb (Catálogo cClassTrib RFB / NCM / RTC)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.cclass_trib_rfb (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    codigo_cclass VARCHAR(20) NOT NULL UNIQUE,
    descricao TEXT NOT NULL,
    tipo_tributacao VARCHAR(50) NOT NULL, -- Geral, Redução 60%, Alíquota Zero, Monofásico, IS
    aliquota_cbs NUMERIC(5,2) DEFAULT 0.00,
    aliquota_ibs NUMERIC(5,2) DEFAULT 0.00,
    aliquota_is NUMERIC(5,2) DEFAULT 0.00,
    ncm_padrao VARCHAR(20),
    dispositivo_lc214 TEXT, -- Artigo e anexo da LC 214/2025
    impacto_pr_resumo TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_cclass_codigo ON public.cclass_trib_rfb(codigo_cclass);
CREATE INDEX IF NOT EXISTS idx_cclass_ncm ON public.cclass_trib_rfb(ncm_padrao);
CREATE INDEX IF NOT EXISTS idx_cclass_tipo ON public.cclass_trib_rfb(tipo_tributacao);

-- ------------------------------------------------------------------------------
-- 3. TABELA: comparador_setorial (Matriz de Transição e Impacto Setorial PR)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.comparador_setorial (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    setor_slug VARCHAR(100) NOT NULL UNIQUE,
    setor_nome VARCHAR(200) NOT NULL,
    icone VARCHAR(50),
    participacao_pib_pr VARCHAR(50),
    
    -- Regime Atual PR
    aliquota_icms_pr VARCHAR(50) NOT NULL,
    icms_beneficio_vigente TEXT NOT NULL,
    pis_cofins_regime TEXT NOT NULL,
    carga_efetiva_estimada_atual VARCHAR(50) NOT NULL,
    
    -- Novo Regime 2027 (CBS inicial e teste)
    regime_2027_cbs_teste TEXT NOT NULL,
    regime_2027_impacto TEXT NOT NULL,
    
    -- Transição 2029-2032 (IBS progressivo vs ICMS decrescente)
    transicao_2029_2032 TEXT NOT NULL,
    aliquota_ibs_estimada VARCHAR(50) NOT NULL,
    aliquota_cbs_estimada VARCHAR(50) NOT NULL,
    regime_diferenciado_tipo VARCHAR(100), -- 'Redução 60%', 'Cesta Básica Nacional', 'Geral', 'Regime Específico'
    
    -- Análise e Recomendações Técnicas ALEP
    riscos_setoriais_pr TEXT[] NOT NULL DEFAULT '{}',
    oportunidades_pr TEXT[] NOT NULL DEFAULT '{}',
    recomendacoes_legislativas TEXT[] NOT NULL DEFAULT '{}',
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_comparador_slug ON public.comparador_setorial(setor_slug);

-- ------------------------------------------------------------------------------
-- 4. TABELA: notas_tecnicas (Dossiês e Pareceres Técnicos Oficiais)
-- ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.notas_tecnicas (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    numero_nota VARCHAR(50) NOT NULL UNIQUE, -- Ex: NT-ALEP-RTC-001/2026
    titulo TEXT NOT NULL,
    subtitulo TEXT,
    setor_relacionado VARCHAR(100),
    relator_comissao VARCHAR(150) DEFAULT 'Comissão Especial da Reforma Tributária - ALEP',
    data_emissao DATE NOT NULL DEFAULT CURRENT_DATE,
    ementa TEXT NOT NULL,
    sumario_executivo TEXT NOT NULL,
    conteudo_tecnico JSONB NOT NULL, -- Seções analíticas, tabelas, metodologia
    conclusao_recomendacao TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'Aprovada para Publicação',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ==============================================================================
-- POLÍTICAS DE ROW LEVEL SECURITY (RLS)
-- ==============================================================================

-- 1. Habilitar RLS em todas as tabelas
ALTER TABLE public.radar_leis_pr ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cclass_trib_rfb ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comparador_setorial ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notas_tecnicas ENABLE ROW LEVEL SECURITY;

-- 2. POLICIES PARA: radar_leis_pr
-- Leitura pública irrestrita (anon + authenticated)
CREATE POLICY "Permitir leitura publica radar_leis_pr"
    ON public.radar_leis_pr
    FOR SELECT
    TO public
    USING (true);

-- Escrita estritamente bloqueada para usuários anônimos (apenas service_role)
CREATE POLICY "Bloquear escrita anonima radar_leis_pr"
    ON public.radar_leis_pr
    FOR ALL
    TO anon
    USING (false)
    WITH CHECK (false);

-- 3. POLICIES PARA: cclass_trib_rfb
CREATE POLICY "Permitir leitura publica cclass_trib_rfb"
    ON public.cclass_trib_rfb
    FOR SELECT
    TO public
    USING (true);

CREATE POLICY "Bloquear escrita anonima cclass_trib_rfb"
    ON public.cclass_trib_rfb
    FOR ALL
    TO anon
    USING (false)
    WITH CHECK (false);

-- 4. POLICIES PARA: comparador_setorial
CREATE POLICY "Permitir leitura publica comparador_setorial"
    ON public.comparador_setorial
    FOR SELECT
    TO public
    USING (true);

CREATE POLICY "Bloquear escrita anonima comparador_setorial"
    ON public.comparador_setorial
    FOR ALL
    TO anon
    USING (false)
    WITH CHECK (false);

-- 5. POLICIES PARA: notas_tecnicas
CREATE POLICY "Permitir leitura publica notas_tecnicas"
    ON public.notas_tecnicas
    FOR SELECT
    TO public
    USING (true);

CREATE POLICY "Bloquear escrita anonima notas_tecnicas"
    ON public.notas_tecnicas
    FOR ALL
    TO anon
    USING (false)
    WITH CHECK (false);

-- ==============================================================================
-- DADOS INICIAIS (SEEDS) INSTITUCIONAIS DO PARANÁ
-- ==============================================================================

INSERT INTO public.comparador_setorial (
    setor_slug, setor_nome, participacao_pib_pr, aliquota_icms_pr,
    icms_beneficio_vigente, pis_cofins_regime, carga_efetiva_estimada_atual,
    regime_2027_cbs_teste, regime_2027_impacto, transicao_2029_2032,
    aliquota_ibs_estimada, aliquota_cbs_estimada, regime_diferenciado_tipo,
    riscos_setoriais_pr, oportunidades_pr, recomendacoes_legislativas
) VALUES
(
    'agronegocio_graos_proteina',
    'Agronegócio (Grãos e Proteína Animal)',
    '33,8% do PIB Estadual',
    '19,5% (Modal) c/ Diferimento/Isenção',
    'Diferimento na etapa primária interna; isenção de ICMS na cesta básica regional de carnes; imunidade integral na exportação (Lei Kandir).',
    'Suspensão na venda de produtor rural com créditos presumidos agroindustriais (Lei 10.925/04).',
    'Carga Líquida Efetiva: 2,8% a 4,5%',
    'Início da CBS a 0,9% compensável com PIS/COFINS em extinção. Teste operacional de conformidade cadastral.',
    'Impacto suave no fluxo de caixa no 1º ano; necessidade de adaptação rápida dos sistemas ERP rurais e cooperativas.',
    'Substituição gradual do ICMS pelo IBS (início com 1/10 em 2029 até 4/10 em 2032). Crédito financeiro amplo e imediato de insumos.',
    '15,6% (com redução de 60%)',
    '8,8% (com redução de 60%)',
    'Redução de 60% e Cesta Básica Nacional Alíquota Zero',
    ARRAY['Extinção de benefícios fiscais locais do RICMS-PR', 'Gestão de saldo credor acumulado de exportação na fase transitória', 'Exigência de nota fiscal eletrônica por pequenos produtores rurais'],
    ARRAY['Não cumulatividade plena sobre bens de capital e energia elétrica', 'Devolução ágil de créditos pelo Comitê Gestor do IBS', 'Simplificação da circulação interestadual sem guerra fiscal'],
    ARRAY['Elaborar PL estadual para o Fundo de Desenvolvimento Regional', 'Acompanhar regulamentação do split payment no Comitê Gestor', 'Adequar cadastros da SEFA-PR para o cClassTrib unificado']
),
(
    'cooperativas_agroindustriais',
    'Cooperativas Agroindustriais',
    'Mais de 60% da safra paranaense',
    '19,5% Modal c/ regimes especiais de diferimento',
    'Ato cooperativo amparado por não-incidência em repasses diretos e incentivos de fomento agropecuário.',
    'PIS/COFINS com exclusão de atos cooperativos da base e créditos vinculados à produção.',
    'Carga Líquida Efetiva: 3,2%',
    'Fixação do regime específico de cooperativas na CBS nos termos da LC 214/2025.',
    'Garantia da neutralidade tributária nos atos entre associado e cooperativa.',
    'Manutenção do regime tributário cooperativo previsto no Art. 146 da CF, com regras claras para repasse de créditos aos cooperados.',
    'Regime Específico',
    'Regime Específico',
    'Regime Específico Cooperativo (Art. 146 CF / LC 214/2025)',
    ARRAY['Necessidade de segregação contábil rigorosa entre ato cooperativo e ato não-cooperativo', 'Adequação dos sistemas de emissão de NF-e e cClassTrib'],
    ARRAY['Segurança jurídica definitiva em nível federal e estadual', 'Recuperação imediata de créditos sobre maquinários e combustíveis'],
    ARRAY['Instituir Grupo de Trabalho ALEP / OCEPAR para acompanhamento permanente da regulamentação no Comitê Gestor']
),
(
    'industria_transformacao',
    'Indústria de Transformação e Bens de Consumo',
    '27,2% do PIB Estadual',
    '19,5% Modal c/ Paraná Competitivo',
    'Programa Paraná Competitivo (crédito outorgado e dilação de prazos para novos investimentos industriais).',
    'Não-cumulatividade padrão (9,25%) com restrições a créditos de insumos indiretos.',
    'Carga Líquida Efetiva: 12,0% a 16,5%',
    'Substituição do PIS/COFINS pela CBS (8,8% alíquota de referência federal provisória).',
    'Fim das disputas de conceito de insumo; tomada imediata de crédito sobre todos os bens e serviços adquiridos.',
    'Convergência entre 2029 e 2032 do ICMS para o IBS, com desidratação gradual dos incentivos estaduais até extinção em 2032.',
    '15,6% a 17,7%',
    '8,8%',
    'Regime Geral (Alíquota Padrão)',
    ARRAY['Perda de atratividade dos contratos vigentes do Paraná Competitivo', 'Necessidade de adaptação aos critérios de transição do Fundo de Compensação de Benefícios Fiscais (FCBF)'],
    ARRAY['Desoneração total de exportações e investimentos produtivos (Capex)', 'Eliminação dos custos de contencioso de glosa de créditos fiscais'],
    ARRAY['Auditar e homologar contratos de incentivos vigentes junto ao TCU e Ministério da Fazenda para fins de indenização pelo FCBF']
),
(
    'transporte_rodoviario_cargas',
    'Transporte Rodoviário de Cargas',
    'Setor logístico estratégico de escoamento para o Porto de Paranaguá',
    '12% a 19,5% (crédito presumido de 20% do ICMS devido)',
    'Opção de crédito presumido de 20% do ICMS para transportadoras que dispensam créditos de entradas.',
    'PIS/COFINS não-cumulativo com crédito sobre combustíveis e pedágios.',
    'Carga Líquida Efetiva: 7,5% a 9,8%',
    'CBS com aproveitamento de crédito sobre aquisição de frotas, combustíveis, pneus e peças.',
    'Possibilidade de tomada ampla de créditos fiscais sobre todas as despesas operacionais.',
    'Migração progressiva para IBS com fim da cumulatividade sobre manutenção e logística interestadual.',
    '15,6%',
    '8,8%',
    'Regime Geral com Desoneração de Insumos',
    ARRAY['Impacto do Imposto Seletivo (IS) sobre caminhões poluentes e combustíveis fósseis', 'Ajuste contratual com embarcadores'],
    ARRAY['Crédito financeiro de 100% sobre combustíveis e pedágios sem travas estaduais', 'Fim da bi-tributação em fretes interestaduais'],
    ARRAY['Propor medidas legislativas estaduais de apoio à modernização de frota sustentável de transporte de cargas do PR']
);

INSERT INTO public.radar_leis_pr (
    numero_lei, ano, tipo, ementa, setor_impactado, status_vigencia,
    dispositivo_afetado, impacto_rtc_classificacao, analise_tecnica, data_publicacao
) VALUES
(
    'Lei Estadual 21.850', 2023, 'Lei Ordinária',
    'Altera a Lei nº 11.580/1996 (Lei Orgânica do ICMS-PR), fixando a alíquota modal interna em 19,5%.',
    'Comércio, Indústria e Serviços Gerais', 'Vigente',
    'Art. 14, caput, da Lei 11.580/1996',
    'Revogação Necessária',
    'Com a entrada em vigor do IBS a partir de 2029 e término do ICMS em 2033, esta alíquota modal do ICMS deixará de existir, sendo substituída pela alíquota estadual de IBS fixada pela ALEP.',
    '2023-12-15'
),
(
    'Lei Estadual 11.580', 1996, 'Lei Ordinária',
    'Dispõe sobre o Imposto sobre Operações Relativas à Circulação de Mercadorias e sobre Prestações de Serviços de Transporte Interestadual e Intermunicipal e de Comunicação - ICMS.',
    'Todos os Setores Econômicos', 'Vigente',
    'Todo o ordenamento legal estadual do ICMS',
    'Revogação Necessária',
    'Constitui o pilar do ICMS no Paraná. Exigirá processo legislativo estruturado de transição entre 2029 e 2032, seguido de revogação tácita/expressa com a implementação final do IBS.',
    '1996-11-14'
),
(
    'Decreto Estadual 6.434', 2017, 'Decreto Estadual',
    'Aprova o Regulamento do ICMS do Estado do Paraná (RICMS/PR).',
    'Setor Produtivo Paranaense', 'Vigente',
    'Regulamento Geral do ICMS',
    'Revogação Necessária',
    'O complexo regulamento de centenas de artigos e anexos cederá lugar à regulamentação nacional uniforme do Comitê Gestor do IBS, restando à ALEP a fixação da alíquota estadual.',
    '2017-06-29'
),
(
    'Lei Estadual 20.945', 2021, 'Lei Ordinária',
    'Institui e prorroga benefícios fiscais no âmbito do Programa Paraná Competitivo.',
    'Indústria de Transformação e Agroindústria', 'Vigente',
    'Incentivos de Crédito Presumido e Diferimento',
    'Impacto Direto',
    'A EC 132/2023 estabelece que incentivos de ICMS convalidados vigem até 31 de dezembro de 2032 com redução progressiva (2029-2032). Empresas deverão requerer compensação via FCBF.',
    '2021-12-20'
);

INSERT INTO public.cclass_trib_rfb (
    codigo_cclass, descricao, tipo_tributacao, aliquota_cbs, aliquota_ibs, aliquota_is,
    ncm_padrao, dispositivo_lc214, impacto_pr_resumo
) VALUES
(
    '001.001.0001',
    'Soja em grãos, inclusive triturada, destinada à industrialização ou alimentação humana/animal',
    'Redução 60%', 3.52, 6.24, 0.00,
    '1201.90.00', 'Art. 8º c/c Anexo I da LC 214/2025',
    'Principal produto da pauta de exportação do PR. Desoneração plena na exportação e redução substancial na cadeia interna de processamento.'
),
(
    '001.002.0005',
    'Carnes de aves (frango congelado e resfriado) e miudezas comestíveis',
    'Alíquota Zero', 0.00, 0.00, 0.00,
    '0207.12.00', 'Art. 4º - Cesta Básica Nacional Alíquota Zero',
    'Impacto direto no polo avícola do Oeste e Sudoeste do PR. Redução a zero de IBS e CBS no consumo interno, estimulando a competitividade e consumo familiar.'
),
(
    '002.001.0010',
    'Tratores agrícolas, colheitadeiras e maquinários de colheita',
    'Geral', 8.80, 15.60, 0.00,
    '8701.91.00', 'Regime Geral de Bens de Capital com Crédito Imediato',
    'Fim do diferimento estadual, substituído pelo direito a crédito financeiro de 100% no mês da aquisição, eliminando retenções patrimoniais.'
),
(
    '005.001.0002',
    'Serviços de transporte rodoviário interestadual e intermunicipal de cargas',
    'Geral', 8.80, 15.60, 0.00,
    'N/A (Serviço)', 'Regime Geral de Serviços',
    'Tributação no destino da prestação com crédito irrestrito sobre aquisições operacionais de frotas e insumos de rodagem.'
);

INSERT INTO public.notas_tecnicas (
    numero_nota, titulo, subtitulo, setor_relacionado, ementa,
    sumario_executivo, relator_comissao, conclusao_recomendacao, conteudo_tecnico
) VALUES
(
    'NT-ALEP-RTC-001/2026',
    'Impactos da Transição Tributária (IBS e CBS) no Agronegócio Paranaense',
    'Análise comparativa das disposições da LC 214/2025 em confronto com a Lei Estadual 11.580/1996 e RICMS-PR',
    'Agronegócio (Grãos e Proteína Animal)',
    'Examina os efeitos fiscais e econômicos da substituição do ICMS pelo IBS no complexo agroindustrial do Estado do Paraná, com destaque para a desoneração da cesta básica e saldo credor de exportações.',
    'A transição do modelo ICMS/PIS/COFINS para o novo regime IBS/CBS apresenta saldo líquido positivo para o agronegócio paranaense no longo prazo, devido à eliminação do efeito cascata e garantia constitucional de devolução célere de saldos credores de exportação. Contudo, impõe severos desafios regulatórios no período 2029-2032 quanto à convivência dos dois sistemas e à extinção de diferimentos locais.',
    'Comissão Especial de Acompanhamento da Reforma Tributária da ALEP',
    'Recomenda-se a criação do Comitê Permanente ALEP-SEFA de Transição Tributária e envio de proposta de regulamentação para compensação do FCBF às indústrias agropecuárias com contratos de investimentos em curso no Estado.',
    '{
        "contexto_legal": "Promulgação da Emenda Constitucional nº 132/2023 e regulamentação pela Lei Complementar nº 214/2025.",
        "pontos_criticos": [
            "Necessidade de adequação cadastral imediata dos produtores pessoa física ao Comitê Gestor do IBS",
            "Fim do diferimento estadual nas vendas internas de insumos agrícolas",
            "Mecanismos de liquidação de saldos credores de ICMS acumulados até 31/12/2032"
        ],
        "metodologia": "Modelagem microeconômica setorial com base nos dados de arrecadação da SEFA-PR e notas fiscais eletrônicas de cooperativas agroindustriais do PR de 2023 a 2025."
    }'::jsonb
);
