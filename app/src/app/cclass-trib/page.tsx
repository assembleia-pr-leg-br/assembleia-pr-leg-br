'use client';

import { useState } from 'react';
import { MOCK_CCLASS, CClassTribItem } from '../../lib/data';

export default function CClassTribPage() {
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedTipo, setSelectedTipo] = useState<string>('TODOS');

  const filteredItems = MOCK_CCLASS.filter((item) => {
    const matchesSearch =
      item.codigo.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.descricao.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.ncmPadrao.toLowerCase().includes(searchTerm.toLowerCase()) ||
      item.dispositivoLC214.toLowerCase().includes(searchTerm.toLowerCase());

    const matchesTipo =
      selectedTipo === 'TODOS' || item.tipoTributacao === selectedTipo;

    return matchesSearch && matchesTipo;
  });

  return (
    <div className="space-y-8">
      {/* Cabeçalho */}
      <div className="border-b border-[#E2E8F0] pb-5">
        <span className="text-xs font-semibold text-[#14532D] tracking-widest uppercase">
          Tabelas Padronizadas da Receita Federal
        </span>
        <h2 className="text-2xl md:text-3xl font-serif font-bold text-[#0F2942] mt-1">
          Consulta cClassTrib RFB: Classificação Tributária RTC
        </h2>
        <p className="text-sm text-slate-600 mt-2 max-w-4xl">
          Tabela unificada com o código de classificação das operações e produtos sob o IBS e CBS (cClassTrib), correlacionada com a Nomenclatura Comum do Mercosul (NCM) e os regimes de desoneração estabelecidos na Lei Complementar nº 214/2025.
        </p>
      </div>

      {/* Barra de Filtro e Busca */}
      <div className="bg-white border border-[#E2E8F0] p-4 flex flex-col md:flex-row gap-4 items-center justify-between">
        <div className="w-full md:w-1/2">
          <input
            type="text"
            placeholder="Buscar por código cClassTrib, NCM ou descrição de mercadoria..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full px-3.5 py-2 text-sm border border-[#CBD5E1] bg-[#F8F9FA] focus:bg-white focus:outline-none focus:border-[#0F2942]"
          />
        </div>

        <div className="flex items-center gap-2 w-full md:w-auto">
          <span className="text-xs text-slate-500 font-semibold uppercase whitespace-nowrap">Regime RTC:</span>
          <select
            value={selectedTipo}
            onChange={(e) => setSelectedTipo(e.target.value)}
            className="px-3 py-2 text-sm border border-[#CBD5E1] bg-white text-[#0F2942] focus:outline-none"
          >
            <option value="TODOS">Todos os Regimes</option>
            <option value="Alíquota Zero">Alíquota Zero (Cesta Básica)</option>
            <option value="Redução 60%">Redução de 60%</option>
            <option value="Geral">Regime Geral Padrão</option>
          </select>
        </div>
      </div>

      {/* Grid Informativo de Regimes */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="bg-white border border-[#E2E8F0] p-4">
          <span className="text-xs font-semibold text-[#14532D] uppercase block">Cesta Básica Nacional</span>
          <p className="text-xs text-slate-600 mt-1">
            Alíquota zero para produtos essenciais (carnes, grãos selecionados, leite). Impacto imediato no varejo alimentar do PR.
          </p>
        </div>
        <div className="bg-white border border-[#E2E8F0] p-4">
          <span className="text-xs font-semibold text-[#0F2942] uppercase block">Redução de 60% (Art. 8º LC 214)</span>
          <p className="text-xs text-slate-600 mt-1">
            Insumos agropecuários, fertilizantes, defensivos e serviços essenciais de saúde e educação.
          </p>
        </div>
        <div className="bg-white border border-[#E2E8F0] p-4">
          <span className="text-xs font-semibold text-slate-700 uppercase block">Regime Geral Não-Cumulativo</span>
          <p className="text-xs text-slate-600 mt-1">
            Alíquotas padrão de referência (IBS 15,6% + CBS 8,8%) com tomada irrestrita de crédito financeiro.
          </p>
        </div>
      </div>

      {/* Tabela de cClassTrib */}
      <div className="bg-white border border-[#E2E8F0] overflow-x-auto">
        <table className="w-full text-left border-collapse text-sm">
          <thead>
            <tr className="bg-[#0F2942] text-white text-xs uppercase tracking-wider font-semibold">
              <th className="py-3 px-4 border-b border-[#0A1926]">cClassTrib</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">NCM Padrão</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Descrição do Item / Atividade</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Tipo de Regime</th>
              <th className="py-3 px-4 border-b border-[#0A1926] text-right">CBS</th>
              <th className="py-3 px-4 border-b border-[#0A1926] text-right">IBS</th>
              <th className="py-3 px-4 border-b border-[#0A1926]">Enquadramento LC 214/2025 & Impacto PR</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-[#E2E8F0]">
            {filteredItems.length === 0 ? (
              <tr>
                <td colSpan={7} className="py-8 text-center text-slate-500 italic">
                  Nenhum código cClassTrib encontrado.
                </td>
              </tr>
            ) : (
              filteredItems.map((item) => (
                <tr key={item.codigo} className="hover:bg-[#F8F9FA] transition-colors">
                  <td className="py-3.5 px-4 font-mono font-bold text-[#0F2942] whitespace-nowrap align-top">
                    {item.codigo}
                  </td>
                  <td className="py-3.5 px-4 font-mono text-xs text-slate-600 whitespace-nowrap align-top">
                    {item.ncmPadrao}
                  </td>
                  <td className="py-3.5 px-4 max-w-sm align-top">
                    <p className="text-xs text-slate-800 leading-snug font-medium">
                      {item.descricao}
                    </p>
                  </td>
                  <td className="py-3.5 px-4 whitespace-nowrap align-top">
                    <span
                      className={`inline-block px-2 py-0.5 text-xs font-semibold rounded-none border ${
                        item.tipoTributacao === 'Alíquota Zero'
                          ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                          : item.tipoTributacao === 'Redução 60%'
                          ? 'bg-blue-50 text-[#0F2942] border-blue-200'
                          : 'bg-slate-100 text-slate-800 border-slate-300'
                      }`}
                    >
                      {item.tipoTributacao}
                    </span>
                  </td>
                  <td className="py-3.5 px-4 text-right font-mono text-xs font-bold text-slate-800 align-top">
                    {item.aliquotaCBS}
                  </td>
                  <td className="py-3.5 px-4 text-right font-mono text-xs font-bold text-[#14532D] align-top">
                    {item.aliquotaIBS}
                  </td>
                  <td className="py-3.5 px-4 text-xs text-slate-700 leading-relaxed max-w-md align-top">
                    <span className="font-semibold text-[#0F2942] block">{item.dispositivoLC214}</span>
                    <span className="text-slate-600 text-[11px] block mt-0.5">{item.impactoPR}</span>
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>
    </div>
  );
}
