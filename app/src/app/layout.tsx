import './globals.css';
import type { Metadata } from 'next';
import Link from 'next/link';

export const metadata: Metadata = {
  title: 'Observatório Legislativo da Reforma Tributária | ALEP-PR',
  description: 'Acompanhamento analítico e institucional da transição tributária (LC 214/2025, IBS e CBS) e seus impactos na legislação e economia do Estado do Paraná.',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="pt-BR">
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500;600&family=Lora:ital,wght@0,500;0,600;0,700;1,400&family=Newsreader:ital,opsz,wght@0,6..72,400;0,6..72,600;0,6..72,700;1,6..72,400&display=swap" rel="stylesheet" />
      </head>
      <body className="min-h-screen flex flex-col bg-[#F8F9FA] text-[#0F2942]">
        {/* Barra Governamental Superior */}
        <div className="bg-[#0A1926] text-slate-300 text-xs py-1.5 px-6 border-b border-navy-700 no-print">
          <div className="max-w-7xl mx-auto flex justify-between items-center">
            <span className="tracking-wide uppercase font-medium">Assembleia Legislativa do Estado do Paraná • ALEP</span>
            <span className="font-mono text-[11px] text-slate-400">Comissão Especial da Reforma Tributária</span>
          </div>
        </div>

        {/* Cabeçalho Institucional Editorial */}
        <header className="bg-white border-b border-[#E2E8F0] shadow-sm no-print">
          <div className="max-w-7xl mx-auto px-6 py-6">
            <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
              <div>
                <span className="text-xs font-semibold text-[#14532D] tracking-widest uppercase mb-1 block">
                  Estudos Fiscais e Regulatórios
                </span>
                <Link href="/" className="group">
                  <h1 className="text-2xl md:text-3xl font-serif font-bold text-[#0F2942] tracking-tight">
                    Observatório Legislativo da Reforma Tributária
                  </h1>
                </Link>
                <p className="text-sm text-slate-600 mt-1 max-w-3xl">
                  Monitoramento técnico das repercussões da Lei Complementar nº 214/2025, EC 132/2023 e transição do ICMS paranaense para IBS e CBS.
                </p>
              </div>

              <div className="flex items-center gap-3">
                <span className="inline-flex items-center px-3 py-1 bg-[#F1F5F9] border border-[#CBD5E1] text-[#0F2942] text-xs font-mono rounded">
                  Status: Transição 2026-2033
                </span>
              </div>
            </div>

            {/* Menu de Navegação Institucional */}
            <nav className="flex items-center gap-8 mt-6 pt-4 border-t border-[#F1F5F9] text-sm font-medium">
              <Link
                href="/comparador"
                className="text-[#0F2942] hover:text-[#14532D] pb-1 border-b-2 border-transparent hover:border-[#14532D] transition-colors"
              >
                1. Comparador Setorial (Split-View)
              </Link>
              <Link
                href="/radar-leis"
                className="text-[#0F2942] hover:text-[#14532D] pb-1 border-b-2 border-transparent hover:border-[#14532D] transition-colors"
              >
                2. Radar de Leis do PR
              </Link>
              <Link
                href="/cclass-trib"
                className="text-[#0F2942] hover:text-[#14532D] pb-1 border-b-2 border-transparent hover:border-[#14532D] transition-colors"
              >
                3. Consulta cClassTrib RFB
              </Link>
              <Link
                href="/nota-tecnica"
                className="text-[#14532D] font-semibold hover:text-[#0F2942] pb-1 border-b-2 border-transparent hover:border-[#0F2942] transition-colors flex items-center gap-1.5"
              >
                <span className="w-1.5 h-1.5 rounded-full bg-[#14532D]"></span>
                Nota Técnica Imprimível
              </Link>
            </nav>
          </div>
        </header>

        {/* Conteúdo Principal */}
        <main className="flex-1 max-w-7xl w-full mx-auto px-6 py-8">
          {children}
        </main>

        {/* Rodapé Institucional */}
        <footer className="bg-white border-t border-[#E2E8F0] mt-16 py-8 px-6 text-xs text-slate-600 no-print">
          <div className="max-w-7xl mx-auto flex flex-col md:flex-row justify-between items-center gap-4">
            <div>
              <p className="font-semibold text-[#0F2942]">Assembleia Legislativa do Estado do Paraná (ALEP)</p>
              <p>Palácio Bento Munhoz da Rocha Netto • Praça Nossa Senhora de Salette, s/n - Centro Cívico, Curitiba - PR</p>
            </div>
            <div className="text-right">
              <p className="font-mono text-slate-500">Dados oficiais parametrizados com a LC 214/2025 e RICMS-PR</p>
              <p className="text-[11px] text-slate-400">P04 - Arquitetura Supabase + Next.js App Router</p>
            </div>
          </div>
        </footer>
      </body>
    </html>
  );
}
