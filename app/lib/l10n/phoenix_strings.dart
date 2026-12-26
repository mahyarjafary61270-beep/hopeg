/// Bilingual Persian (default) & English localization strings for Phoenix VPN.
/// Created by Mahyar.
class PhoenixStrings {
  final bool isPersian;

  const PhoenixStrings({this.isPersian = true});

  String get appName => isPersian ? 'فونیکس وی‌پی‌ان' : 'Phoenix VPN';
  String get subtitle => isPersian ? 'ساخته شده توسط مهیار' : 'Built by Mahyar';

  // Navigation (NO Accounts tab!)
  String get navHome => isPersian ? 'خانه' : 'Home';
  String get navServers => isPersian ? 'سرورها' : 'Servers';
  String get navSettings => isPersian ? 'تنظیمات' : 'Settings';

  // Connection states
  String get statusDisconnected => isPersian ? 'آفلاین — آماده اتصال' : 'Offline — Ready';
  String get statusConnecting => isPersian ? 'در حال روشن کردن سپر ققنوس...' : 'Igniting Phoenix Shield...';
  String get statusConnected => isPersian ? 'محافظت‌شده و متصل' : 'Protected & Connected';

  String get tapToConnect => isPersian ? 'اتصال' : 'Connect';
  String get tapToDisconnect => isPersian ? 'قطع اتصال' : 'Disconnect';

  // Metrics
  String get download => isPersian ? 'دانلود' : 'Download';
  String get upload => isPersian ? 'آپلود' : 'Upload';
  String get ping => isPersian ? 'پینگ' : 'Ping';
  String get duration => isPersian ? 'مدت اتصال' : 'Session';

  // Server & Hidden Pool status
  String get smartNodePool => isPersian ? 'انتخاب خودکار نود فعال' : 'Auto Active Node Pool';
  String get poolRandomHint => isPersian
      ? 'توزیع تصادفی هوشمند بین نودهای سالم'
      : 'Smart random load-balancing across healthy nodes';
  String get bestServer => isPersian ? 'بهترین سرور (خودکار)' : 'Best Server (Auto)';
  String get changeServer => isPersian ? 'تغییر' : 'Switch';
  String get switchNode => isPersian ? 'تعویض نود فعال' : 'Rotate Active Node';

  // Settings
  String get language => isPersian ? 'زبان برنامه' : 'Language';
  String get mode => isPersian ? 'حالت اتصال' : 'Tunnel Mode';
  String get tunMode => isPersian ? 'حالت کامل سیستم (TUN)' : 'System-wide TUN Mode';
  String get proxyMode => isPersian ? 'حالت پروکسی سیستم' : 'System Proxy Mode';
  String get dnsOverHttps => isPersian ? 'DNS رمزنگاری‌شده (DoH)' : 'Encrypted DNS (DoH)';
  String get tlsFrag => isPersian ? 'تکه‌تکه‌سازی TLS (ضد فیلتر)' : 'TLS Fragmentation';
  String get autoStart => isPersian ? 'اجرا با شروع ویندوز' : 'Launch on Windows startup';
  String get versionLabel => isPersian ? 'نسخه' : 'Version';
}
