'use client';

import { useState } from 'react';
import { MOCK_RADAR_LEIS, LawRadarItem } from '../../lib/data';

export default function RadarLeisPage() {
  const [searchTerm, setSearchTerm] = useState('');
  const [filterImpacto, setFilterImpacto] = useState<string>('TODOS');

  const filteredLaws = MOCK_RADAR_LEIS.filter((item) => {
    const matchesSearch =
      item.numero.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.ementa.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.setor.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.dispositivoAfetado.toLowerCase().includes(searchTerm.toLowerCase());

    const matchesImpact =
      filterImpacto === 'TODOS' || item.impactoRTC === filterImpacto;

    return matchesSearch && matchesImpact;
  });

  return (
    <div className="space-y-8">
      {/* Cabeçalho */}
      <div className="border-b border-[#E2E8F0] pb-5">
        <span className="text-xs font-semibold text-[#14532D] tracking-widest uppercase">
          Módulo de Monitoramento Normativo
        </span>
        <h2 className="text-2xl md:text-3xl font-serif font-bold text-[#0F2942] mt-1">
          Radar de Leis do Paraná: Impacto da Reforma Tributária
        </h2>
        <p className="text-sm text-slate-600 mt-2 max-w-4xl">
          Inventário analítico da legislação paranaense afetada pela Emenda Constitucional nº 132/2023 e Lei Complementar nº 214/2025, identificando diplomas a serem revogados, adaptados ou mantidos no Estado do Paraná.
        </p>
      </div>

      {/* Controles de Busca e Filtro */}
      <div className="bg-white border border-[#E2E8F0] p-4 flex flex-col md:flex-row gap-4 items-center justify-between">
        <div className="w-full md:w-1/2">
          <input
            type="text"
            placeholder="Buscar por número da lei, ementa, setor ou artigo..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full px-3.5 py-2 text-sm border border-[#CBD5E1] bg-[#F8F9FA] focus:bg-white focus:outline-none focus:border-[#0F2942]"
          />
        </div>

        <div className="flex items-center gap-2 w-full md:w-auto">
          <span className="text-xs text-slate-500 font-semibold uppercase whitespace-nowrap">Classificação:</span>
          <select
            value={filterImpacto}
            onChange={(e) => setFilterImpacto(e.target.value)}
            className="px-3 py-2 text-sm border border-[#CBD5E1] bg-white text-[#0F2942] focus:outline-none"
          >
            <option value="TODOS">Todos os Impactos</option>
            <option value="Revogação Necessária">Revogação Necessária</option>
            <option value="Impacto Direto">Impacto Direto</option>
            <option value="Impacto Indireto">Impacto Indireto</option>
            <option value="Manutenção">Manutenção</option>
          </select>
        </div>
      </div>

      {/* Tabela Editorial Institucional */}
      <div className="bg-white border border-[#E2E8F0] overflow-x-auto">
        <table className="w-full text-left border-collapse text-sm">
          <thead>
            <tr className="bg-[#0F2942] text-white text-xs uppercase tracking-wider font-semibold">
              <th className="py-3 px-4 border-b border-[#0A1926]">Diploma Legal</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Ano / Vigência</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Ementa e Objeto Legal</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Setor / Dispositivo</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Classificação RTC</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Diagnóstico Técnico ALEP</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-[#E2E8F0]">
            {filteredLaws.length === 0 ? (
              <tr>
                <td colSpan={6} className="py-8 text-center text-slate-500 italic">
                  Nenhum diploma legal encontrado para os critérios pesquisados.
                </td>
              </tr>
            ) : (
              filteredLaws.map((item) => {
                const isRevogacao = item.impactoRTC === 'Revogação Necessária';
                const isDireto = item.impactoRTC === 'Impacto Direto';

                return (
                  <tr key={item.id} className="hover:bg-[#F8F9FA] transition-colors">
                    <td className="py-4 px-4 align-top font-semibold text-[#0F2942] whitespace-nowrap">
                      {item.numero}
                      <span className="block text-[11px] font-normal text-slate-500">{item.tipo}</span>
                    </td>

                    <td className="py-4 px-4 align-top whitespace-nowrap">
                      <span className="font-mono text-xs">{item.ano}</span>
                      <span className="block text-[11px] text-slate-500">{item.vigencia}</span>
                    </td>

                    <td className="py-4 px-4 align-top max-w-sm">
                      <p className="text-xs text-slate-800 leading-relaxed font-serif">
                        {item.ementa}
                      </p>
                      <span className="text-[10px] text-slate-400 block mt-1 font-mono">
                        Publicação: {item.dataPublicacao}
                      </span>
                    </td>

                    <td className="py-4 px-4 align-top text-xs">
                      <span className="font-semibold text-slate-700 block">{item.setor}</span>
                      <span className="text-slate-500 text-[11px] block mt-0.5">{item.dispositivoAfetado}</span>
                    </td>

                    <td className="py-4 px-4 align-top whitespace-nowrap">
                      <span
                        className={`inline-block px-2 py-0.5 text-xs font-semibold rounded-none border ${
                          isRevogacao
                            ? 'bg-rose-50 text-rose-800 border-rose-200'
                            : isDireto
                            ? 'bg-amber-50 text-amber-800 border-amber-200'
                            : 'bg-emerald-50 text-emerald-800 border-emerald-200'
                        }`}
                      >
                        {item.impactoRTC}
                      </span>
                    </td>

                    <td className="py-4 px-4 align-top text-xs text-slate-700 leading-relaxed max-w-xs">
                      {item.analiseTecnica}
                    </td>
                  </tr>
                );
              })
            )}
          </tbody>
        </table>
      </div>

      {/* Nota de Rodapé Regulamentar */}
      <div className="bg-[#F8F9FA] p-4 border border-[#E2E8F0] text-xs text-slate-600">
        <p>
          <strong>Orientações Metodológicas da ALEP:</strong> Os diplomas marcados como <em>&quot;Revogação Necessária&quot;</em> terão sua vigência exaurida de acordo com o art. 130 da Lei Complementar nº 214/2025, não devendo ser alterados unilateralmente de modo a criar litígios contra o Comitê Gestor do IBS.
        </p>
      </div>
    </div>
  );
}
