export interface SectorComparison {
  slug: string;
  name: string;
  pibShare: string;
  regimeAtual: {
    icmsModal: string;
    beneficioFiscal: string;
    pisCofins: string;
    cargaEfetiva: string;
    detalhes: string;
  };
  regime2027: {
    cbsTeste: string;
    impactoImediato: string;
  };
  transicao20292032: {
    cronograma: string;
    aliquotaIBS: string;
    aliquotaCBS: string;
    tratamentoEspecial: string;
  };
  analiseAlep: {
    riscos: string[];
    oportunidades: string[];
    recomendacoes: string[];
  };
}

export interface LawRadarItem {
  id: string;
  numero: string;
  ano: number;
  tipo: string;
  ementa: string;
  setor: string;
  vigencia: 'Vigente' | 'Em Transição' | 'Revogada';
  impactoRTC: 'Impacto Direto' | 'Impacto Indireto' | 'Revogação Necessária' | 'Manutenção';
  dispositivoAfetado: string;
  analiseTecnica: string;
  dataPublicacao: string;
}

export interface CClassTribItem {
  codigo: string;
  descricao: string;
  tipoTributacao: 'Geral' | 'Redução 60%' | 'Alíquota Zero' | 'Regime Específico';
  aliquotaCBS: string;
  aliquotaIBS: string;
  aliquotaIS: string;
  ncmPadrao: string;
  dispositivoLC214: string;
  impactoPR: string;
}

// Fallback Mock Data com rigor técnico e institucional da ALEP
export const MOCK_SECTORS: SectorComparison[] = [
  {
    slug: 'agronegocio_graos_proteina',
    name: 'Agronegócio (Grãos e Proteína Animal)',
    pibShare: '33,8% do PIB Paranaense',
    regimeAtual: {
      icmsModal: '19,5% (Lei PR 21.850/23)',
      beneficioFiscal: 'Diferimento amplo nas saídas internas de insumos e grãos; isenção da cesta básica estadual; imunidade na exportação (Lei Kandir).',
      pisCofins: 'Suspensão com créditos presumidos agropecuários para adquirentes do Lucro Real (Lei 10.925/04).',
      cargaEfetiva: '2,8% a 4,5% (Carga Líquida)',
      detalhes: 'Elevada complexidade no controle de diferimentos e acúmulo de créditos de exportação na SEFA-PR.'
    },
    regime2027: {
      cbsTeste: '0,9% (compensável com PIS/COFINS)',
      impactoImediato: 'Adaptação dos softwares fiscais de produtores rurais integrados e controle de notas fiscais eletrônicas.'
    },
    transicao20292032: {
      cronograma: 'Transição progressiva (1/10 em 2029 até 4/10 em 2032), mantendo 6/10 do ICMS até extinção em 2033.',
      aliquotaIBS: '6,24% (Redução de 60%) / 0,00% (Cesta Básica)',
      aliquotaCBS: '3,52% (Redução de 60%) / 0,00% (Cesta Básica)',
      tratamentoEspecial: 'Art. 8º da LC 214/2025 (Redução de 60% para insumos e alimentos) e Art. 4º (Cesta Básica Nacional Alíquota Zero).'
    },
    analiseAlep: {
      riscos: [
        'Extinção de regimes de diferimento estadual previstos no RICMS-PR.',
        'Necessidade de devolução tempestiva de créditos acumulados pelo Comitê Gestor do IBS.',
        'Adequação contábil dos pequenos produtores rurais familiares ao sistema eletrônico nacional.'
      ],
      oportunidades: [
        'Direito a crédito financeiro integral e imediato na aquisição de maquinários e combustíveis.',
        'Extinção definitiva de glosas interestaduais de ICMS por guerra fiscal.',
        'Desoneração total do frete de exportação para os portos de Paranaguá e Antonina.'
      ],
      recomendacoes: [
        'Acompanhar a instalação da câmara paranaense no Comitê Gestor do IBS.',
        'Instituir programa estadual de capacitação fiscal para cooperados e agropecuaristas.',
        'Auditar estoques de créditos de ICMS homologados antes de 2029.'
      ]
    }
  },
  {
    slug: 'cooperativas_agroindustriais',
    name: 'Cooperativas Agroindustriais',
    pibShare: 'Mais de 60% da produção agrícola do PR',
    regimeAtual: {
      icmsModal: '19,5% (Modal c/ regimes de fomento)',
      beneficioFiscal: 'Regime de neutralidade do ato cooperativo com diferimento nas operações entre cooperado e cooperativa.',
      pisCofins: 'Exclusão dos atos cooperativos típicos da base de cálculo com tomada de créditos permitida.',
      cargaEfetiva: '3,2% (Carga média estimada)',
      detalhes: 'Estrutura fundamental de suporte social e econômico em mais de 300 municípios paranaenses.'
    },
    regime2027: {
      cbsTeste: 'Aplicação das regras de ato cooperativo previstas na LC 214/2025.',
      impactoImediato: 'Parametrização contábil entre atos cooperativos e não-cooperativos para evitar bi-tributação.'
    },
    transicao20292032: {
      cronograma: 'Garantia constitucional da não-bitributação do ato cooperativo (Art. 146, III, "c" da CF/88).',
      aliquotaIBS: 'Regime Específico de Cooperativas',
      aliquotaCBS: 'Regime Específico de Cooperativas',
      tratamentoEspecial: 'Regime Específico Cooperativo regulado pela LC 214/2025.'
    },
    analiseAlep: {
      riscos: [
        'Controvérsias na segregação de atos mistos (comercialização com não-cooperados).',
        'Complexidade no split payment em vendas de cooperativas para o varejo.'
      ],
      oportunidades: [
        'Aproveitamento tempestivo de créditos das aquisições de fertilizantes e agroquímicos.',
        'Isonomia concorrencial em operações interestaduais.'
      ],
      recomendacoes: [
        'Fortalecer a interlocução do Grupo Parlamentar do Cooperativismo da ALEP com a OCEPAR.',
        'Monitorar notas normativas da Secretaria Especial da Reforma Tributária (SRT).'
      ]
    }
  },
  {
    slug: 'industria_transformacao',
    name: 'Indústria de Transformação e Bens de Consumo',
    pibShare: '27,2% do PIB Paranaense',
    regimeAtual: {
      icmsModal: '19,5% (Modal c/ Paraná Competitivo)',
      beneficioFiscal: 'Programa Paraná Competitivo (crédito presumido, dilação de ICMS incremental, diferimento na energia).',
      pisCofins: 'Regime não-cumulativo ordinário a 9,25% com litígios constantes no CARF sobre conceito de insumo.',
      cargaEfetiva: '12,0% a 16,5%',
      detalhes: 'Guerra fiscal histórica entre estados do Sul e Sudeste para atração de plantas fabris.'
    },
    regime2027: {
      cbsTeste: 'Extinção do PIS/COFINS e início da CBS (alíquota estimada de 8,8%).',
      impactoImediato: 'Apropriação ampla de créditos sobre despesas gerais de administração e marketing, reduzindo litígios.'
    },
    transicao20292032: {
      cronograma: 'Redução progressiva dos benefícios de ICMS autorizados pelo CONFAZ e transição para o IBS pleno.',
      aliquotaIBS: '15,6% (Alíquota Padrão Estimada)',
      aliquotaCBS: '8,8% (Alíquota Padrão Estimada)',
      tratamentoEspecial: 'Regime Geral com compensação de incentivos via Fundo de Compensação de Benefícios Fiscais (FCBF).'
    },
    analiseAlep: {
      riscos: [
        'Desidratação progressiva dos contratos vigentes do programa Paraná Competitivo entre 2029 e 2032.',
        'Necessidade de assegurar o correto repasse dos recursos federais do FCBF às indústrias paranaenses.'
      ],
      oportunidades: [
        'Crédito financeiro de 100% sobre aquisição de máquinas e instalações industriais no primeiro mês.',
        'Fim da trava de 48 meses (CIAP) para apropriação de ativos permanentes.'
      ],
      recomendacoes: [
        'Elaborar inventário rigoroso de todos os decretos concessivos da Lei Estadual nº 20.945/2021.',
        'Atuar junto à bancada federal do PR para fiscalização das cotas do FCBF.'
      ]
    }
  },
  {
    slug: 'transporte_rodoviario_cargas',
    name: 'Transporte Rodoviário de Cargas',
    pibShare: 'Eixo logístico vital para o Porto de Paranaguá',
    regimeAtual: {
      icmsModal: '12% (interestadual) / 19,5% (interno) com opção de crédito presumido de 20%',
      beneficioFiscal: 'Convênio ICMS 106/96 (crédito outorgado de 20% do imposto devido, vedados outros créditos).',
      pisCofins: 'Regime não-cumulativo com creditamento restrito a combustíveis e lubrificantes.',
      cargaEfetiva: '7,5% a 9,8%',
      detalhes: 'Conflitos constantes quanto ao local da prestação e validação de documentos fiscais nas divisas estaduais.'
    },
    regime2027: {
      cbsTeste: 'Creditamento integral na aquisição de caminhões, implementos, óleo diesel, arla e pedágios.',
      impactoImediato: 'Alívio significativo nos custos de renovação de frota de transportadoras paranaenses.'
    },
    transicao20292032: {
      cronograma: 'Tributação com base exclusiva no princípio do destino da carga, acabando com a guerra fiscal de emplacamentos.',
      aliquotaIBS: '15,6% (Padrão)',
      aliquotaCBS: '8,8% (Padrão)',
      tratamentoEspecial: 'Regime Geral Não-Cumulativo com apropriação irrestrita de insumos.'
    },
    analiseAlep: {
      riscos: [
        'Eventual incidência de Imposto Seletivo (IS) sobre combustíveis fósseis e veículos pesados.',
        'Adaptação de frotas autônomas e pequenos frotistas ao sistema split payment.'
      ],
      oportunidades: [
        'Fim das barreiras físicas e postos fiscais de fronteira interestadual.',
        'Recuperação de créditos de ICMS retidos em fretes interestaduais.'
      ],
      recomendacoes: [
        'Acompanhar a tramitação das leis que definem o fato gerador do Imposto Seletivo na ANP e RFB.',
        'Propor desonerações tributárias estaduais acessórias de taxas de fiscalização de transporte.'
      ]
    }
  }
];

export const MOCK_RADAR_LEIS: LawRadarItem[] = [
  {
    id: '1',
    numero: 'Lei Estadual nº 21.850',
    ano: 2023,
    tipo: 'Lei Ordinária',
    ementa: 'Altera a Lei nº 11.580/1996 (Lei Orgânica do ICMS-PR), majorando a alíquota modal interna do ICMS para 19,5%.',
    setor: 'Comércio, Indústria e Serviços',
    vigencia: 'Vigente',
    impactoRTC: 'Revogação Necessária',
    dispositivoAfetado: 'Art. 14, caput, da Lei 11.580/1996',
    analiseTecnica: 'A alíquota modal paranaense de ICMS deixará de existir gradualmente entre 2029 e 2032, sendo integralmente substituída pela alíquota de IBS fixada em lei pela ALEP.',
    dataPublicacao: '15/12/2023'
  },
  {
    id: '2',
    numero: 'Lei Estadual nº 11.580',
    ano: 1996,
    tipo: 'Lei Ordinária',
    ementa: 'Dispõe sobre o ICMS no âmbito do Estado do Paraná, suas hipóteses de incidência, base de cálculo, alíquotas e penalidades.',
    setor: 'Todos os Setores Econômicos',
    vigencia: 'Vigente',
    impactoRTC: 'Revogação Necessária',
    dispositivoAfetado: 'Todo o diploma legal estruturador do imposto estadual.',
    analiseTecnica: 'Exigirá da Assembleia Legislativa a elaboração do Estatuto de Transição Tributária do Paraná e posterior revogação formal quando o IBS entrar em vigência plena em 2033.',
    dataPublicacao: '14/11/1996'
  },
  {
    id: '3',
    numero: 'Decreto Estadual nº 6.434',
    ano: 2017,
    tipo: 'Decreto Regulamentar',
    ementa: 'Aprova o Regulamento do ICMS do Estado do Paraná (RICMS/PR).',
    setor: 'Geral',
    vigencia: 'Vigente',
    impactoRTC: 'Revogação Necessária',
    dispositivoAfetado: 'Complexo regulatório de apuração, livros e anexos fiscais estaduais.',
    analiseTecnica: 'As normas procedimentais migrarão para o Regulamento Nacional Único do Comitê Gestor do IBS, retirando dos Estados a autonomia regulatória dispersa.',
    dataPublicacao: '29/06/2017'
  },
  {
    id: '4',
    numero: 'Lei Estadual nº 20.945',
    ano: 2021,
    tipo: 'Lei Ordinária',
    ementa: 'Reformula e prorroga benefícios fiscais e operacionais vinculados ao Programa Paraná Competitivo.',
    setor: 'Indústria e Agroindústria',
    vigencia: 'Em Transição',
    impactoRTC: 'Impacto Direto',
    dispositivoAfetado: 'Concessões de crédito presumido e dilação contratual de recolhimento.',
    analiseTecnica: 'Conforme art. 14 da EC 132/2023, incentivos fiscais convalidados serão reduzidos à razão de 25% ao ano entre 2029 e 2032. O Estado do PR deverá submeter a relação de beneficiários ao FCBF.',
    dataPublicacao: '20/12/2021'
  },
  {
    id: '5',
    numero: 'Lei Estadual nº 19.848',
    ano: 2019,
    tipo: 'Lei Ordinária',
    ementa: 'Dispõe sobre a organização básica administrativa do Poder Executivo Estadual, incluindo atribuições da SEFA e CRE.',
    setor: 'Administração Fazendária',
    vigencia: 'Vigente',
    impactoRTC: 'Manutenção',
    dispositivoAfetado: 'Estrutura da Coordenação da Receita do Estado (CRE).',
    analiseTecnica: 'A fiscalização e cobrança do IBS continuarão sendo exercidas pelas administrações tributárias estaduais, exigindo adequação de carreiras para a atuação compartilhada no Comitê Gestor.',
    dataPublicacao: '03/05/2019'
  }
];

export const MOCK_CCLASS: CClassTribItem[] = [
  {
    codigo: '001.001.0001',
    descricao: 'Soja em grãos, inclusive triturada, destinada à industrialização, ração ou alimentação',
    tipoTributacao: 'Redução 60%',
    aliquotaCBS: '3,52%',
    aliquotaIBS: '6,24%',
    aliquotaIS: '0,00%',
    ncmPadrao: '1201.90.00',
    dispositivoLC214: 'Art. 8º c/c Anexo I da LC 214/2025',
    impactoPR: 'Protege a cadeia primária do Paraná, mantendo baixa oneração na produção agropecuária interna.'
  },
  {
    codigo: '001.002.0005',
    descricao: 'Carnes de aves (frango congelado e resfriado) e miudezas comestíveis',
    tipoTributacao: 'Alíquota Zero',
    aliquotaCBS: '0,00%',
    aliquotaIBS: '0,00%',
    aliquotaIS: '0,00%',
    ncmPadrao: '0207.12.00',
    dispositivoLC214: 'Art. 4º - Cesta Básica Nacional Alíquota Zero',
    impactoPR: 'Impacto altamente positivo para a avicultura do Oeste e Sudoeste do Paraná, garantindo isenção total de ponta a ponta.'
  },
  {
    codigo: '001.003.0012',
    descricao: 'Fertilizantes químicos, adubos NPK e corretivos de solo',
    tipoTributacao: 'Redução 60%',
    aliquotaCBS: '3,52%',
    aliquotaIBS: '6,24%',
    aliquotaIS: '0,00%',
    ncmPadrao: '3105.20.00',
    dispositivoLC214: 'Art. 8º - Insumos Agropecuários e Aquícolas',
    impactoPR: 'Reduz o custo de insumos que atualmente dependiam de convênios instáveis do CONFAZ (Convênio 100/97).'
  },
  {
    codigo: '002.001.0010',
    descricao: 'Tratores agrícolas, colheitadeiras e implementos mecanizados',
    tipoTributacao: 'Geral',
    aliquotaCBS: '8,80%',
    aliquotaIBS: '15,60%',
    aliquotaIS: '0,00%',
    ncmPadrao: '8701.91.00',
    dispositivoLC214: 'Regime Geral com Crédito Financeiro Integral Imediato',
    impactoPR: 'Apesar da alíquota nominal, produtor e cooperativa adquirentes apropriam 100% de crédito para compensação imediata.'
  },
  {
    codigo: '005.001.0002',
    descricao: 'Serviços de transporte rodoviário interestadual e intermunicipal de cargas',
    tipoTributacao: 'Geral',
    aliquotaCBS: '8,80%',
    aliquotaIBS: '15,60%',
    aliquotaIS: '0,00%',
    ncmPadrao: 'Serviço Prestado',
    dispositivoLC214: 'Regime Geral Não-Cumulativo de Prestação de Serviços',
    impactoPR: 'Elimina as distorções tributárias em transportes com destino ao Porto de Paranaguá.'
  }
];

// Utilitário de recuperação de dados setoriais e legislações
export function getSectorData(slug?: string): SectorComparison[] {
  if (slug) {
    return MOCK_SECTORS.filter(s => s.slug === slug);
  }
  return MOCK_SECTORS;
}
