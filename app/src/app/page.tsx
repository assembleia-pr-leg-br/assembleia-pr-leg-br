import Link from 'next/link';
import { MOCK_SECTORS, MOCK_RADAR_LEIS, MOCK_CCLASS } from '../lib/data';

export default function HomePage() {
  return (
    <div className="space-y-10">
      {/* Editorial Hero Banner */}
      <section className="bg-white border border-[#E2E8F0] p-8 rounded-none">
        <div className="max-w-4xl space-y-4">
          <div className="inline-block px-2.5 py-1 bg-[#F0FDF4] border border-[#DCFCE7] text-[#14532D] text-xs font-semibold uppercase tracking-wider">
            Painel Técnico de Apoio Parlamentar
          </div>
          <h2 className="text-3xl md:text-4xl font-serif font-bold text-[#0F2942] leading-tight">
            Arquitetura de Transição do Sistema Tributário Paranaense
          </h2>
          <p className="text-base text-slate-700 leading-relaxed">
            Plataforma analítica desenvolvida para subsidiar deputados estaduais, comissões temáticas e a sociedade civil na transição do ICMS estadual (Lei 11.580/1996 e Lei 21.850/2023) para o Imposto sobre Bens e Serviços (IBS) e Contribuição sobre Bens e Serviços (CBS), sob a vigência da Lei Complementar nº 214/2025.
          </p>

          <div className="pt-4 flex flex-wrap gap-4">
            <Link
              href="/comparador"
              className="inline-flex items-center justify-center px-5 py-2.5 bg-[#0F2942] text-white text-sm font-medium hover:bg-[#1A365D] transition-colors"
            >
              Acessar Comparador Setorial Split-View →
            </Link>
            <Link
              href="/nota-tecnica"
              className="inline-flex items-center justify-center px-5 py-2.5 bg-white text-[#0F2942] border border-[#0F2942] text-sm font-medium hover:bg-[#F8F9FA] transition-colors"
            >
              Emitir Nota Técnica Imprimível (PDF)
            </Link>
          </div>
        </div>
      </section>

      {/* Grid de Acesso aos 3 Módulos Obrigatórios */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {/* Módulo 1 */}
        <div className="bg-white border border-[#E2E8F0] p-6 flex flex-col justify-between">
          <div className="space-y-3">
            <span className="text-xs font-mono font-bold text-[#14532D] tracking-wider uppercase">Módulo 01</span>
            <h3 className="text-xl font-serif font-bold text-[#0F2942]">Comparador Setorial</h3>
            <p className="text-sm text-slate-600 leading-relaxed">
              Visualização comparativa lado a lado: <strong>Regime Atual do PR</strong> versus <strong>Novo Regime 2027</strong> e o cronograma de transição 2029-2032 para Agronegócio, Cooperativas, Indústria e Transporte.
            </p>
          </div>
          <div className="pt-6 mt-4 border-t border-[#F1F5F9]">
            <Link href="/comparador" className="text-sm font-medium text-[#0F2942] hover:text-[#14532D]">
              Explorar Matriz Setorial →
            </Link>
          </div>
        </div>

        {/* Módulo 2 */}
        <div className="bg-white border border-[#E2E8F0] p-6 flex flex-col justify-between">
          <div className="space-y-3">
            <span className="text-xs font-mono font-bold text-[#14532D] tracking-wider uppercase">Módulo 02</span>
            <h3 className="text-xl font-serif font-bold text-[#0F2942]">Radar de Leis do Paraná</h3>
            <p className="text-sm text-slate-600 leading-relaxed">
              Mapeamento exaustivo da legislação tributária paranaense impactada: Leis Ordinárias, Decretos e RICMS-PR, com diagnóstico de revogação obrigatória e adequação legislativa.
            </p>
          </div>
          <div className="pt-6 mt-4 border-t border-[#F1F5F9]">
            <Link href="/radar-leis" className="text-sm font-medium text-[#0F2942] hover:text-[#14532D]">
              Consultar Legislação Paranaense →
            </Link>
          </div>
        </div>

        {/* Módulo 3 */}
        <div className="bg-white border border-[#E2E8F0] p-6 flex flex-col justify-between">
          <div className="space-y-3">
            <span className="text-xs font-mono font-bold text-[#14532D] tracking-wider uppercase">Módulo 03</span>
            <h3 className="text-xl font-serif font-bold text-[#0F2942]">Catálogo cClassTrib RFB</h3>
            <p className="text-sm text-slate-600 leading-relaxed">
              Tabela unificada de Códigos de Classificação Tributária da Receita Federal cruzada com NCM e dispositivos da LC 214/2025, evidenciando reduções de 60% e alíquotas zero no PR.
            </p>
          </div>
          <div className="pt-6 mt-4 border-t border-[#F1F5F9]">
            <Link href="/cclass-trib" className="text-sm font-medium text-[#0F2942] hover:text-[#14532D]">
              Pesquisar Códigos Tributários →
            </Link>
          </div>
        </div>
      </div>

      {/* Indicadores Síntese do Paraná */}
      <section className="bg-white border border-[#E2E8F0] p-6">
        <h3 className="text-sm font-semibold text-[#0F2942] uppercase tracking-wider mb-4 border-b border-[#E2E8F0] pb-2">
          Panorama Síntese da Transição no Paraná
        </h3>
        <div className="grid grid-cols-2 md:grid-cols-4 gap-6">
          <div>
            <span className="text-xs text-slate-500 block">Alíquota Modal ICMS Atual</span>
            <span className="text-2xl font-serif font-bold text-[#0F2942] font-mono-numbers">19,5%</span>
            <span className="text-[11px] text-slate-500 block mt-0.5">Lei PR nº 21.850/2023</span>
          </div>
          <div>
            <span className="text-xs text-slate-500 block">Alíquota IBS de Referência (Est.)</span>
            <span className="text-2xl font-serif font-bold text-[#14532D] font-mono-numbers">15,6%</span>
            <span className="text-[11px] text-slate-500 block mt-0.5">Projeção Comitê Gestor</span>
          </div>
          <div>
            <span className="text-xs text-slate-500 block">Início da Fase de Teste (CBS)</span>
            <span className="text-2xl font-serif font-bold text-[#0F2942] font-mono-numbers">2027</span>
            <span className="text-[11px] text-slate-500 block mt-0.5">Alíquota teste 0,9%</span>
          </div>
          <div>
            <span className="text-xs text-slate-500 block">Extinção Definitiva do ICMS</span>
            <span className="text-2xl font-serif font-bold text-[#0F2942] font-mono-numbers">2033</span>
            <span className="text-[11px] text-slate-500 block mt-0.5">Vigência integral do IBS</span>
          </div>
        </div>
      </section>
    </div>
  );
}
