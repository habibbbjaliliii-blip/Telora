class AppConfig {
  // مقدارها را فقط با Project URL و anon/public key پر کنید.
  // هرگز service_role key را در اپ موبایل قرار ندهید.
  static const supabaseUrl = 'YOUR_SUPABASE_PROJECT_URL';
  static const supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  static bool get isConfigured =>
      supabaseUrl.startsWith('https://') &&
      !supabaseAnonKey.startsWith('YOUR_');
}
