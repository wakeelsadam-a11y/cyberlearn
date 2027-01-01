import '../models/tool.dart';

final List<Tool> tools = [
  Tool(name: 'Nmap', arabicName: 'ماسح المنافذ', description: 'أداة استكشاف الشبكة وتدقيق الأمان', usage: 'فحص المنافذ في شبكتك الخاصة', category: 'شبكات', learnUrl: 'https://tryhackme.com/module/nmap'),
  Tool(name: 'Wireshark', arabicName: 'متتبع الشبكة', description: 'أداة تحليل حزم الشبكة', usage: 'تحليل حركة مرور شبكتك المنزلية', category: 'شبكات', learnUrl: 'https://tryhackme.com/module/wireshark'),
  Tool(name: 'Burp Suite', arabicName: 'ماسح ثغرات الويب', description: 'منصة اختبار أمان تطبيقات الويب', usage: 'اختبار موقع تملكه أو مصرح لك', category: 'ويب', learnUrl: 'https://portswigger.net/web-security'),
  Tool(name: 'Metasploit', arabicName: 'استغلال الثغرات', description: 'إطار عمل اختبار الاختراق', usage: 'التدريب في بيئات معملية', category: 'استغلال', learnUrl: 'https://tryhackme.com/module/metasploit'),
  Tool(name: 'Kali Linux', arabicName: 'نظام التشغيل', description: 'توزيعة Linux لاختبار الاختراق', usage: 'بيئة عمل تحتوي أدوات أمان', category: 'نظام', learnUrl: 'https://www.kali.org/docs/'),
  Tool(name: 'John the Ripper', arabicName: 'كاسر كلمات المرور', description: 'أداة اختبار قوة كلمات المرور', usage: 'اختبار قوة كلمات مرورك', category: 'كلمات مرور', learnUrl: 'https://tryhackme.com/module/password-attacks'),
  Tool(name: 'Maltego', arabicName: 'أداة OSINT', description: 'منصة استخبارات مفتوحة المصدر', usage: 'تحليل المعلومات المتاحة علناً', category: 'استخبارات', learnUrl: 'https://www.maltego.com/'),
  Tool(name: 'Autopsy', arabicName: 'التحليل الجنائي الرقمي', description: 'منصة تحليل جنائي رقمي', usage: 'تحليل الأدلة الرقمية تعليمياً', category: 'تحليل جنائي', learnUrl: 'https://www.autopsy.com/'),
  Tool(name: 'Aircrack-ng', arabicName: 'تدقيق شبكات Wi-Fi', description: 'مجموعة أدوات تدقيق أمان WiFi', usage: 'اختبار أمان شبكة تملكها', category: 'لاسلكي', learnUrl: 'https://tryhackme.com/module/wifi-hacking'),
];
