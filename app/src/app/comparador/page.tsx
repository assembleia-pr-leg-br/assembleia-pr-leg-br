'use client';

import { useState } from 'react';
import { MOCK_SECTORS } from '../../lib/data';

export default function ComparadorSetorialPage() {
  const [selectedSlug, setSelectedSlug] = useState<string>(MOCK_SECTORS[0].slug);

  const currentSector = MOCK_SECTORS.find(s => s.slug === selectedSlug) || MOCK_SECTORS[0];

  return (
    <div className="space-y-8">
      {/* Cabeçalho da Página */}
      <div className="border-b border-[#E2E8F0] pb-5">
        <span className="text-xs font-semibold text-[#14532D] tracking-widest uppercase">
          Módulo de Análise Comparativa
        </span>
        <h2 className="text-2xl md:text-3xl font-serif font-bold text-[#0F2942] mt-1">
          Comparador Setorial: Regime Atual PR vs Novo Regime (LC 214/2025)
        </h2>
        <p className="text-sm text-slate-600 mt-2 max-w-4xl">
          Matriz split-view que confronta o modelo tributário vigente no Estado do Paraná (ICMS, RICMS-PR e PIS/COFINS) com as regras do Novo Regime em 2027 e o cronograma de transição para o IBS/CBS de 2029 a 2032.
        </p>
      </div>

      {/* Seletor de Setores Econômicos */}
      <div className="flex flex-wrap gap-2 pb-2">
        {MOCK_SECTORS.map((sector) => {
          const isSelected = sector.slug === selectedSlug;
          return (
            <button
              key={sector.slug}
              onClick={() => setSelectedSlug(sector.slug)}
              className={`px-4 py-2 text-sm font-medium transition-colors border ${
                isSelected
                  ? 'bg-[#0F2942] text-white border-[#0F2942]'
                  : 'bg-white text-slate-700 border-[#E2E8F0] hover:border-slate-400'
              }`}
            >
              {sector.name}
            </button>
          );
        })}
      </div>

      {/* Ficha Resumo do Setor Selecionado */}
      <div className="bg-white border border-[#E2E8F0] p-4 flex flex-col sm:flex-row justify-between items-start sm:items-center gap-2">
        <div>
          <span className="text-xs uppercase text-slate-500 font-semibold block">Setor Analisado</span>
          <h3 className="text-xl font-serif font-bold text-[#0F2942]">{currentSector.name}</h3>
        </div>
        <div className="text-left sm:text-right">
          <span className="text-xs uppercase text-slate-500 font-semibold block">Representatividade Estadual</span>
          <span className="font-mono text-sm font-semibold text-[#14532D]">{currentSector.pibShare}</span>
        </div>
      </div>

      {/* MATRIZ SPLIT-VIEW: LADO A LADO */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* COLUNA ESQUERDA: REGIME ATUAL PARANÁ */}
        <div className="bg-white border border-[#CBD5E1] p-6 space-y-6">
          <div className="border-b border-[#E2E8F0] pb-3 flex justify-between items-center">
            <div>
              <span className="text-xs font-mono font-semibold text-slate-500 uppercase tracking-wider block">
                Ordenamento Vigente (PR)
              </span>
              <h4 className="text-lg font-serif font-bold text-[#0F2942]">Regime Atual Paraná</h4>
            </div>
            <span className="px-2.5 py-1 text-[11px] font-mono bg-[#F1F5F9] border border-[#CBD5E1] text-[#0F2942]">
              ICMS + PIS/COFINS
            </span>
          </div>

          {/* Alíquota e Benefícios Atuais */}
          <div className="space-y-4">
            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Alíquota Modal de ICMS</span>
              <p className="text-base font-mono font-bold text-[#0F2942] mt-0.5">
                {currentSector.regimeAtual.icmsModal}
              </p>
            </div>

            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Carga Líquida Efetiva Estimada</span>
              <p className="text-base font-mono font-bold text-[#14532D] mt-0.5">
                {currentSector.regimeAtual.cargaEfetiva}
              </p>
            </div>

            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Tratamento Fiscal e Benefícios Vigentes</span>
              <p className="text-sm text-slate-700 leading-relaxed mt-1 bg-[#F8F9FA] p-3 border border-[#E2E8F0]">
                {currentSector.regimeAtual.beneficioFiscal}
              </p>
            </div>

            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Tributação Federal Cumulativa/Não-Cumulativa</span>
              <p className="text-sm text-slate-700 leading-relaxed mt-1">
                {currentSector.regimeAtual.pisCofins}
              </p>
            </div>

            <div className="border-t border-[#F1F5F9] pt-3">
              <span className="text-xs text-slate-500 uppercase font-semibold block">Gargalos Operacionais no PR</span>
              <p className="text-xs text-slate-600 mt-1 italic">
                {currentSector.regimeAtual.detalhes}
              </p>
            </div>
          </div>
        </div>

        {/* COLUNA DIREITA: NOVO REGIME (LC 214/2025 E TRANSIÇÃO) */}
        <div className="bg-white border border-[#CBD5E1] p-6 space-y-6">
          <div className="border-b border-[#E2E8F0] pb-3 flex justify-between items-center">
            <div>
              <span className="text-xs font-mono font-semibold text-[#14532D] uppercase tracking-wider block">
                Constituição Federal & LC 214/2025
              </span>
              <h4 className="text-lg font-serif font-bold text-[#14532D]">
                Novo Regime 2027 / Transição 2029-2032
              </h4>
            </div>
            <span className="px-2.5 py-1 text-[11px] font-mono bg-[#F0FDF4] border border-[#DCFCE7] text-[#14532D]">
              IBS + CBS Pleno
            </span>
          </div>

          <div className="space-y-4">
            {/* 2027 CBS Teste */}
            <div className="bg-[#F8F9FA] p-3 border border-[#E2E8F0]">
              <div className="flex justify-between items-center mb-1">
                <span className="text-xs font-semibold text-[#0F2942] uppercase">Fase Inicial (2027)</span>
                <span className="text-xs font-mono text-[#0F2942] font-semibold">{currentSector.regime2027.cbsTeste}</span>
              </div>
              <p className="text-xs text-slate-700 leading-relaxed">
                {currentSector.regime2027.impactoImediato}
              </p>
            </div>

            {/* Transição 2029-2032 */}
            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Cronograma de Transição (2029 - 2032)</span>
              <p className="text-sm text-slate-700 leading-relaxed mt-1">
                {currentSector.transicao20292032.cronograma}
              </p>
            </div>

            <div className="grid grid-cols-2 gap-4">
              <div>
                <span className="text-xs text-slate-500 uppercase font-semibold block">Alíquota IBS Estimada</span>
                <p className="text-sm font-mono font-bold text-[#14532D] mt-0.5">
                  {currentSector.transicao20292032.aliquotaIBS}
                </p>
              </div>
              <div>
                <span className="text-xs text-slate-500 uppercase font-semibold block">Alíquota CBS Estimada</span>
                <p className="text-sm font-mono font-bold text-[#0F2942] mt-0.5">
                  {currentSector.transicao20292032.aliquotaCBS}
                </p>
              </div>
            </div>

            <div>
              <span className="text-xs text-slate-500 uppercase font-semibold block">Regime Específico / Diferenciado</span>
              <p className="text-sm text-slate-700 leading-relaxed mt-1 bg-[#F0FDF4] p-3 border border-[#DCFCE7]">
                {currentSector.transicao20292032.tratamentoEspecial}
              </p>
            </div>
          </div>
        </div>
      </div>

      {/* Parecer Técnico e Recomendações ALEP */}
      <div className="bg-white border border-[#E2E8F0] p-6 space-y-6">
        <h4 className="text-base font-serif font-bold text-[#0F2942] border-b border-[#E2E8F0] pb-2">
          Análise de Risco & Recomendações Parlamentares (ALEP)
        </h4>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div className="space-y-2">
            <span className="text-xs font-semibold text-rose-800 uppercase tracking-wider block">
              Pontos de Atenção & Riscos
            </span>
            <ul className="text-xs text-slate-700 space-y-1.5 list-disc list-inside">
              {currentSector.analiseAlep.riscos.map((risco, i) => (
                <li key={i} className="leading-relaxed">{risco}</li>
              ))}
            </ul>
          </div>

          <div className="space-y-2">
            <span className="text-xs font-semibold text-[#14532D] uppercase tracking-wider block">
              Ganhos & Oportunidades Fiscais
            </span>
            <ul className="text-xs text-slate-700 space-y-1.5 list-disc list-inside">
              {currentSector.analiseAlep.oportunidades.map((op, i) => (
                <li key={i} className="leading-relaxed">{op}</li>
              ))}
            </ul>
          </div>

          <div className="space-y-2">
            <span className="text-xs font-semibold text-[#0F2942] uppercase tracking-wider block">
              Recomendações Legislativas ALEP
            </span>
            <ul className="text-xs text-slate-700 space-y-1.5 list-disc list-inside">
              {currentSector.analiseAlep.recomendacoes.map((rec, i) => (
                <li key={i} className="leading-relaxed">{rec}</li>
              ))}
            </ul>
          </div>
        </div>
      </div>
    </div>
  );
}
