import { createClient } from '@supabase/supabase-js';

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL || 'https://observatorio-rtc-alep.supabase.co';
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY || 'dummy_anon_key';

// Cliente Supabase com permissão pública (leitura)
export const supabase = createClient(supabaseUrl, supabaseAnonKey);
