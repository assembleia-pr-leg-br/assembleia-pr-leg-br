import sectoresReal from '../data/sectores_real.json';
import radarLeisReal from '../data/radar_leis_real.json';
import cclassReal from '../data/cclass_real.json';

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

// DADOS REAIS CONSUMIDOS DE ../dossies (8 setores do Paraná)
export const MOCK_SECTORS: SectorComparison[] = sectoresReal as unknown as SectorComparison[];

// DADOS REAIS CONSUMIDOS DE ../matriz_pr/de_para.json (15 leis e normas estaduais)
export const MOCK_RADAR_LEIS: LawRadarItem[] = radarLeisReal as unknown as LawRadarItem[];

// DADOS REAIS CONSUMIDOS DE ../data_rfc/json/classificacao_tributaria.json (202 registros oficiais RFB)
export const MOCK_CCLASS: CClassTribItem[] = cclassReal as unknown as CClassTribItem[];

export function getSectorData(slug?: string): SectorComparison[] {
  if (slug) {
    return MOCK_SECTORS.filter(s => s.slug === slug);
  }
  return MOCK_SECTORS;
}
