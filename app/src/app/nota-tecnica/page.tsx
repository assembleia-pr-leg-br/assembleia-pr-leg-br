'use client';

export default function NotaTecnicaPage() {
  const handlePrint = () => {
    window.print();
  };

  return (
    <div className="space-y-8">
      {/* Barra de Ação de Impressão */}
      <div className="bg-white border border-[#E2E8F0] p-4 flex flex-col sm:flex-row justify-between items-center gap-4 no-print">
        <div>
          <h2 className="text-lg font-serif font-bold text-[#0F2942]">
            Nota Técnica Parlamentar (Versão Oficial Impressa / PDF)
          </h2>
          <p className="text-xs text-slate-500">
            Documento formatado segundo os padrões de editoração da Assembleia Legislativa do Estado do Paraná.
          </p>
        </div>
        <button
          onClick={handlePrint}
          className="inline-flex items-center gap-2 px-5 py-2.5 bg-[#0F2942] text-white text-sm font-semibold hover:bg-[#1A365D] transition-colors shadow-sm"
        >
          <svg
            className="w-4 h-4"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              strokeWidth={2}
              d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"
            />
          </svg>
          Imprimir / Salvar PDF
        </button>
      </div>

      {/* DOCUMENTO OFICIAL IMPRIMÍVEL */}
      <article className="bg-white border border-[#CBD5E1] p-8 md:p-14 text-black max-w-4xl mx-auto print-container shadow-sm">
        {/* Cabeçalho Institucional Oficial */}
        <header className="border-b-2 border-[#0F2942] pb-6 mb-8 text-center">
          <div className="flex justify-center items-center mb-3">
            {/* Brasão / Insígnia Textual Institucional */}
            <div className="border border-[#0F2942] px-4 py-1 text-xs font-mono font-bold tracking-widest uppercase text-[#0F2942]">
              ESTADO DO PARANÁ • PODER LEGISLATIVO
            </div>
          </div>
          <h1 className="text-xl md:text-2xl font-serif font-bold tracking-tight text-[#0F2942] uppercase">
            Assembleia Legislativa do Estado do Paraná
          </h1>
          <h2 className="text-sm font-sans font-semibold text-slate-700 tracking-wide mt-1">
            Comissão Especial de Acompanhamento da Reforma Tributária (RTC)
          </h2>
          <div className="flex justify-between items-center text-[11px] text-slate-500 font-mono mt-4 pt-3 border-t border-[#E2E8F0]">
            <span>NOTA TÉCNICA Nº ALEP-RTC-001/2026</span>
            <span>DATA DE EMISSÃO: 30 DE NOVEMBRO DE 2026</span>
          </div>
        </header>

        {/* Ementa Oficial */}
        <div className="bg-[#F8F9FA] border-l-4 border-[#0F2942] p-4 mb-8">
          <span className="text-xs font-mono font-bold text-slate-500 uppercase block mb-1">Ementa:</span>
          <p className="text-sm font-serif italic text-slate-800 leading-relaxed text-justify">
            &quot;Análise estrutural dos impactos da Emenda Constitucional nº 132/2023 e da Lei Complementar nº 214/2025 sobre a legislação tributária do Estado do Paraná (Lei Estadual nº 11.580/1996 e Lei nº 21.850/2023). Avaliação do período de transição 2029-2032 para o Agronegócio, Cooperativas Agroindustriais e Indústria de Transformação.&quot;
          </p>
        </div>

        {/* Seção 1: Sumário Executivo */}
        <section className="space-y-3 mb-8">
          <h3 className="text-base font-serif font-bold text-[#0F2942] uppercase tracking-wide border-b border-[#CBD5E1] pb-1">
            1. Sumário Executivo & Diagnóstico Geral
          </h3>
          <p className="text-sm text-slate-800 leading-relaxed text-justify">
            A promulgação da Lei Complementar nº 214/2025 consagra a maior reestruturação do sistema tributário brasileiro desde 1965. No âmbito do Estado do Paraná, a substituição gradual do ICMS pelo Imposto sobre Bens e Serviços (IBS) e pela Contribuição sobre Bens e Serviços (CBS) impõe a necessidade premente de revisão do ordenamento legal estadual. A alíquota modal interna de 19,5%, fixada pela Lei nº 21.850/2023, perderá sua eficácia jurídica durante a transição 2029-2032, exigindo da ALEP protagonismo na fixação das alíquotas estaduais de referência do IBS e fiscalização dos repasses do Fundo de Compensação de Benefícios Fiscais (FCBF).
          </p>
        </section>

        {/* Seção 2: Matriz Sintética de Transição */}
        <section className="space-y-4 mb-8">
          <h3 className="text-base font-serif font-bold text-[#0F2942] uppercase tracking-wide border-b border-[#CBD5E1] pb-1">
            2. Matriz de Cronograma & Alíquotas de Transição
          </h3>
          <table className="w-full text-left border border-[#CBD5E1] text-xs">
            <thead className="bg-[#F1F5F9]">
              <tr className="border-b border-[#CBD5E1] font-semibold text-[#0F2942]">
                <th className="p-2.5">Ano / Fase</th>
                <th className="p-2.5">Competência Federal (CBS)</th>
                <th className="p-2.5">Competência Estadual (ICMS / IBS)</th>
                <th className="p-2.5">Situação dos Benefícios Fiscais do PR</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[#CBD5E1]">
              <tr>
                <td className="p-2.5 font-mono font-bold">2026</td>
                <td className="p-2.5">Fase preparatória e regulamentação complementar</td>
                <td className="p-2.5">ICMS vigente integral (19,5% modal no PR)</td>
                <td className="p-2.5">Paraná Competitivo com eficácia plena</td>
              </tr>
              <tr>
                <td className="p-2.5 font-mono font-bold">2027 - 2028</td>
                <td className="p-2.5">CBS teste (0,9%) compensável com PIS/COFINS</td>
                <td className="p-2.5">IBS teste (0,1%) com compensação federativa</td>
                <td className="p-2.5">Auditoria dos estoques de saldo credor</td>
              </tr>
              <tr>
                <td className="p-2.5 font-mono font-bold">2029 - 2032</td>
                <td className="p-2.5">CBS definitiva (extinção de PIS e COFINS)</td>
                <td className="p-2.5">Redução progressiva de 1/10 a 4/10 do ICMS; entrada do IBS</td>
                <td className="p-2.5">Redução de benefícios à razão de 25% ao ano</td>
              </tr>
              <tr className="bg-[#F8F9FA]">
                <td className="p-2.5 font-mono font-bold text-[#14532D]">2033</td>
                <td className="p-2.5 font-semibold">Vigência plena da CBS</td>
                <td className="p-2.5 font-semibold text-[#14532D]">Extinção definitiva do ICMS; IBS integral no PR</td>
                <td className="p-2.5">Início da indenização final via FCBF</td>
              </tr>
            </tbody>
          </table>
        </section>

        {/* Seção 3: Impacto nos Setores Âncora do Paraná */}
        <section className="space-y-4 mb-8">
          <h3 className="text-base font-serif font-bold text-[#0F2942] uppercase tracking-wide border-b border-[#CBD5E1] pb-1">
            3. Parecer Específico por Cadeia Econômica
          </h3>

          <div className="space-y-3 text-xs leading-relaxed text-slate-800">
            <div>
              <h4 className="font-bold text-[#0F2942] text-sm">3.1 Complexo Agroindustrial & Cooperativas</h4>
              <p className="mt-1 text-justify">
                A aplicação do art. 8º da LC 214/2025 assegura redução de 60% nas operações internas de fertilizantes, sementes e rações, enquanto o art. 4º zera as alíquotas da Cesta Básica Nacional (carnes, leite e ovos). Para as cooperativas do Paraná, a consagração do princípio da não-incidência sobre o ato cooperativo na LC 214 afasta o risco de cumulatividade nas operações com cooperados. Contudo, a liquidação dos saldos credores de ICMS decorrentes de exportações agrícolas exigirá monitoramento rigoroso pela SEFA-PR.
              </p>
            </div>

            <div>
              <h4 className="font-bold text-[#0F2942] text-sm">3.2 Setor de Logística e Transporte de Cargas</h4>
              <p className="mt-1 text-justify">
                O transporte rodoviário interestadual, fundamental para a movimentação da safra até o Porto de Paranaguá, passará a ser tributado integralmente pelo princípio do destino, eliminando a cumulatividade de fretes em cascata e garantindo crédito imediato sobre aquisições de caminhões, combustíveis e manutenção.
              </p>
            </div>
          </div>
        </section>

        {/* Seção 4: Recomendações Legislativas Conclusivas */}
        <section className="space-y-3 mb-10">
          <h3 className="text-base font-serif font-bold text-[#0F2942] uppercase tracking-wide border-b border-[#CBD5E1] pb-1">
            4. Recomendações Conclusivas para a ALEP
          </h3>
          <ol className="list-decimal list-inside text-xs text-slate-800 space-y-2 leading-relaxed text-justify">
            <li>
              <strong>Criação da Comissão Permanente de Transição Tributária:</strong> Articular canal direto de interlocução técnica entre os deputados estaduais, a Coordenação da Receita do Estado (CRE/SEFA) e os representantes paranaenses no Comitê Gestor do IBS.
            </li>
            <li>
              <strong>Elaboração do Anteprojeto de Adequação do RICMS-PR:</strong> Identificar formalmente todas as leis estaduais cujos dispositivos contrariam o regime uniforme do IBS, programando sua revogação harmoniosa até 31/12/2032.
            </li>
            <li>
              <strong>Homologação dos Incentivos para o FCBF:</strong> Requisitar ao Poder Executivo o levantamento oficial dos contratos de investimentos industriais regidos pela Lei Estadual nº 20.945/2021 para garantir a indenização fidedigna dos direitos adquiridos junto ao Ministério da Fazenda.
            </li>
          </ol>
        </section>

        {/* Assinatura Institucional */}
        <div className="pt-8 border-t border-[#CBD5E1] flex flex-col md:flex-row justify-between items-center text-center gap-6">
          <div>
            <div className="w-48 border-b border-black mb-1 mx-auto"></div>
            <p className="text-xs font-bold text-[#0F2942]">Relatoria Especial da Reforma Tributária</p>
            <p className="text-[11px] text-slate-600">Assembleia Legislativa do Paraná</p>
          </div>
          <div className="text-right text-[10px] font-mono text-slate-400">
            <p>Hash de Autenticidade: 0x9BF284E1A3C4</p>
            <p>Documento gerado pelo Observatório ALEP-RTC</p>
          </div>
        </div>
      </article>
    </div>
  );
}
