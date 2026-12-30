// PCS Margdarshan site settings. Fill in the two values from your Supabase project
// (Project Settings > API Keys). Both are meant to be public; your data is
// protected by the row-level security rules in supabase/schema.sql.
// NEVER put the secret key or the service_role key here.
// While both values are empty the site still works: progress is kept in the browser only.
window.PCSM_CONFIG = {
  supabaseUrl: 'https://lssnhovswgtbidvwkgkc.supabase.co',
  supabaseAnonKey: 'sb_publishable_0ZI73ZJGnH3ZyFa3BuPcNQ_7AsmcwM2',
  // true: once Supabase is set up, visitors sign in before tests, Check answer and solutions.
  // false: everything is open and sign-in is optional.
  requireLogin: true
};
