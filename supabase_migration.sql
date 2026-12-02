-- ==============================================================================
-- 1. TABELA PRINCIPAL DE EMPRESAS (RANKING RECLAME AQUI)
-- ==============================================================================
CREATE TABLE IF NOT EXISTS companies (
  id            TEXT PRIMARY KEY,
  name          TEXT NOT NULL,
  handle        TEXT NOT NULL,
  score         NUMERIC(4,1),
  is_unrated    BOOLEAN NOT NULL DEFAULT false,
  avatar_url    TEXT,
  initials      TEXT,
  avatar_bg     TEXT,
  status_type   TEXT CHECK (status_type IN ('score','nao_recomendada','sem_reputacao','nao_cadastrada')),
  solution_rate NUMERIC(5,2),
  ra_status     TEXT,
  complaints_count INTEGER,
  category      TEXT,
  created_at    BIGINT NOT NULL
);

-- Habilitar Row Level Security (RLS)
ALTER TABLE companies ENABLE ROW LEVEL SECURITY;

-- Políticas de acesso público para companies
DROP POLICY IF EXISTS "Leitura pública" ON companies;
CREATE POLICY "Leitura pública" ON companies
  FOR SELECT USING (true);

DROP POLICY IF EXISTS "Escrita pública" ON companies;
CREATE POLICY "Escrita pública" ON companies
  FOR ALL USING (true) WITH CHECK (true);


-- ==============================================================================
-- 2. TABELA DE RELATÓRIOS EXECUTIVOS DO RECLAME AQUI
-- ==============================================================================
CREATE TABLE IF NOT EXISTS reports (
  id                  TEXT PRIMARY KEY DEFAULT 'default',
  company_name        TEXT NOT NULL,
  cnpj                TEXT,
  segment             TEXT NOT NULL,
  report_date         TEXT NOT NULL,
  prepared_by         TEXT NOT NULL,
  semester            JSONB NOT NULL,
  monthly             JSONB NOT NULL,
  monthly_history     JSONB NOT NULL DEFAULT '[]'::jsonb,
  reasons             JSONB NOT NULL DEFAULT '[]'::jsonb,
  total_reasons_count INTEGER NOT NULL DEFAULT 0,
  created_at          BIGINT NOT NULL,
  updated_at          BIGINT NOT NULL
);

-- Habilitar Row Level Security (RLS)
ALTER TABLE reports ENABLE ROW LEVEL SECURITY;

-- Políticas de acesso público para reports
DROP POLICY IF EXISTS "Leitura pública de relatórios" ON reports;
CREATE POLICY "Leitura pública de relatórios" ON reports
  FOR SELECT USING (true);

DROP POLICY IF EXISTS "Escrita pública de relatórios" ON reports;
CREATE POLICY "Escrita pública de relatórios" ON reports
  FOR ALL USING (true) WITH CHECK (true);


-- ==============================================================================
-- 3. INSERÇÃO DOS DADOS INICIAIS DO RELATÓRIO EXECUTIVO (SE NÃO EXISTIR)
-- ==============================================================================
INSERT INTO reports (
  id,
  company_name,
  cnpj,
  segment,
  report_date,
  prepared_by,
  semester,
  monthly,
  monthly_history,
  reasons,
  total_reasons_count,
  created_at,
  updated_at
) VALUES (
  'default',
  'Nexus Soluções Financeiras',
  '12.345.678/0001-90',
  'Serviços ao Consumidor',
  '30 de Novembro de 2026',
  'Lucas Eduardo',
  '{
    "reputationTier": "Ótimo",
    "reputationScore": 8.1,
    "analyzedPeriod": "01/06/2026 a 30/11/2026 (6 meses)",
    "receivedComplaints": 108,
    "answeredComplaints": 108,
    "waitingAnswerComplaints": 0,
    "evaluatedComplaints": 77,
    "resolvedComplaints": 60,
    "unresolvedComplaints": 17,
    "unevaluatedComplaints": 31,
    "wouldDoBusinessAgainRate": 70.1,
    "averageConsumerScore": 7.79,
    "averageResponseTime": "5 dias e 3 horas"
  }'::jsonb,
  '{
    "id": "2026-11",
    "monthLabel": "Novembro / 2026",
    "shortLabel": "Nov/26",
    "totalComplaints": 10,
    "receivedComplaints": 10,
    "answeredComplaints": 10,
    "unevaluatedComplaints": 5,
    "unresolvedComplaints": 0,
    "resolvedComplaints": 5,
    "evaluatedComplaints": 5,
    "wouldDoBusinessAgainCount": 5,
    "wouldNotDoBusinessAgainCount": 0,
    "scoreBreakdown": [
      { "score": 10, "count": 5 }
    ]
  }'::jsonb,
  '[
    {
      "id": "2026-11",
      "monthLabel": "Novembro / 2026",
      "shortLabel": "Nov/26",
      "totalComplaints": 10,
      "receivedComplaints": 10,
      "answeredComplaints": 10,
      "unevaluatedComplaints": 5,
      "unresolvedComplaints": 0,
      "resolvedComplaints": 5,
      "evaluatedComplaints": 5,
      "wouldDoBusinessAgainCount": 5,
      "wouldNotDoBusinessAgainCount": 0,
      "scoreBreakdown": [
        { "score": 10, "count": 5 }
      ]
    },
    {
      "id": "2026-10",
      "monthLabel": "Outubro / 2026",
      "shortLabel": "Out/26",
      "totalComplaints": 15,
      "receivedComplaints": 15,
      "answeredComplaints": 15,
      "unevaluatedComplaints": 9,
      "unresolvedComplaints": 1,
      "resolvedComplaints": 5,
      "evaluatedComplaints": 6,
      "wouldDoBusinessAgainCount": 4,
      "wouldNotDoBusinessAgainCount": 2,
      "scoreBreakdown": [
        { "score": 10, "count": 4 },
        { "score": 5, "count": 2 }
      ]
    },
    {
      "id": "2026-09",
      "monthLabel": "Setembro / 2026",
      "shortLabel": "Set/26",
      "totalComplaints": 24,
      "receivedComplaints": 24,
      "answeredComplaints": 24,
      "unevaluatedComplaints": 3,
      "unresolvedComplaints": 6,
      "resolvedComplaints": 15,
      "evaluatedComplaints": 21,
      "wouldDoBusinessAgainCount": 13,
      "wouldNotDoBusinessAgainCount": 8,
      "scoreBreakdown": [
        { "score": 10, "count": 13 },
        { "score": 8, "count": 1 },
        { "score": 5, "count": 1 },
        { "score": 1, "count": 1 },
        { "score": 0, "count": 5 }
      ]
    },
    {
      "id": "2026-08",
      "monthLabel": "Agosto / 2026",
      "shortLabel": "Ago/26",
      "totalComplaints": 22,
      "receivedComplaints": 22,
      "answeredComplaints": 22,
      "unevaluatedComplaints": 7,
      "unresolvedComplaints": 4,
      "resolvedComplaints": 11,
      "evaluatedComplaints": 15,
      "wouldDoBusinessAgainCount": 9,
      "wouldNotDoBusinessAgainCount": 6,
      "scoreBreakdown": [
        { "score": 10, "count": 11 },
        { "score": 7, "count": 1 },
        { "score": 0, "count": 3 }
      ]
    },
    {
      "id": "2026-07",
      "monthLabel": "Julho / 2026",
      "shortLabel": "Jul/26",
      "totalComplaints": 22,
      "receivedComplaints": 22,
      "answeredComplaints": 22,
      "unevaluatedComplaints": 5,
      "unresolvedComplaints": 3,
      "resolvedComplaints": 14,
      "evaluatedComplaints": 17,
      "wouldDoBusinessAgainCount": 14,
      "wouldNotDoBusinessAgainCount": 3,
      "scoreBreakdown": [
        { "score": 10, "count": 14 },
        { "score": 4, "count": 1 },
        { "score": 1, "count": 1 },
        { "score": 0, "count": 1 }
      ]
    },
    {
      "id": "2026-06",
      "monthLabel": "Junho / 2026",
      "shortLabel": "Jun/26",
      "totalComplaints": 16,
      "receivedComplaints": 16,
      "answeredComplaints": 16,
      "unevaluatedComplaints": 5,
      "unresolvedComplaints": 1,
      "resolvedComplaints": 10,
      "evaluatedComplaints": 11,
      "wouldDoBusinessAgainCount": 9,
      "wouldNotDoBusinessAgainCount": 2,
      "scoreBreakdown": [
        { "score": 10, "count": 9 },
        { "score": 4, "count": 1 },
        { "score": 0, "count": 1 }
      ]
    },
    {
      "id": "2026-05",
      "monthLabel": "Maio / 2026",
      "shortLabel": "Mai/26",
      "totalComplaints": 13,
      "receivedComplaints": 13,
      "answeredComplaints": 13,
      "unevaluatedComplaints": 6,
      "unresolvedComplaints": 2,
      "resolvedComplaints": 5,
      "evaluatedComplaints": 7,
      "wouldDoBusinessAgainCount": 1,
      "wouldNotDoBusinessAgainCount": 6,
      "scoreBreakdown": [
        { "score": 9, "count": 1 },
        { "score": 5, "count": 1 },
        { "score": 0, "count": 5 }
      ]
    },
    {
      "id": "2026-04",
      "monthLabel": "Abril / 2026",
      "shortLabel": "Abr/26",
      "totalComplaints": 23,
      "receivedComplaints": 23,
      "answeredComplaints": 23,
      "unevaluatedComplaints": 12,
      "unresolvedComplaints": 3,
      "resolvedComplaints": 8,
      "evaluatedComplaints": 11,
      "wouldDoBusinessAgainCount": 3,
      "wouldNotDoBusinessAgainCount": 8,
      "scoreBreakdown": [
        { "score": 7, "count": 1 },
        { "score": 5, "count": 1 },
        { "score": 4, "count": 2 },
        { "score": 3, "count": 1 },
        { "score": 0, "count": 6 }
      ]
    },
    {
      "id": "2026-03",
      "monthLabel": "Março / 2026",
      "shortLabel": "Mar/26",
      "totalComplaints": 24,
      "receivedComplaints": 24,
      "answeredComplaints": 24,
      "unevaluatedComplaints": 17,
      "unresolvedComplaints": 4,
      "resolvedComplaints": 3,
      "evaluatedComplaints": 7,
      "wouldDoBusinessAgainCount": 0,
      "wouldNotDoBusinessAgainCount": 7,
      "scoreBreakdown": [
        { "score": 0, "count": 7 }
      ]
    }
  ]'::jsonb,
  '[
    {
      "id": "1",
      "reason": "Problemas financeiros (reembolso, estorno e valores pagos)",
      "count": 4,
      "percentage": 40,
      "percentageFormatted": "40,00%",
      "department": "Financeiro / Cobrança"
    },
    {
      "id": "2",
      "reason": "Atendimento e comunicação",
      "count": 2,
      "percentage": 20,
      "percentageFormatted": "20,00%",
      "department": "Suporte / Operações"
    },
    {
      "id": "3",
      "reason": "Problemas com financiamento e redução de parcelas",
      "count": 2,
      "percentage": 20,
      "percentageFormatted": "20,00%",
      "department": "Contratos / Negociação"
    },
    {
      "id": "4",
      "reason": "Cobrança de taxas e documentos",
      "count": 1,
      "percentage": 10,
      "percentageFormatted": "10,00%",
      "department": "Financeiro / Documentação"
    },
    {
      "id": "5",
      "reason": "Ligações insistentes / solicitação de remoção de dados",
      "count": 1,
      "percentage": 10,
      "percentageFormatted": "10,00%",
      "department": "Telemarketing / Contato"
    }
  ]'::jsonb,
  10,
  1796083200000,
  1796083200000
) ON CONFLICT (id) DO UPDATE SET
  company_name = EXCLUDED.company_name,
  cnpj = EXCLUDED.cnpj,
  segment = EXCLUDED.segment,
  report_date = EXCLUDED.report_date,
  prepared_by = EXCLUDED.prepared_by,
  semester = EXCLUDED.semester,
  monthly = EXCLUDED.monthly,
  monthly_history = EXCLUDED.monthly_history,
  reasons = EXCLUDED.reasons,
  total_reasons_count = EXCLUDED.total_reasons_count,
  updated_at = EXCLUDED.updated_at;
