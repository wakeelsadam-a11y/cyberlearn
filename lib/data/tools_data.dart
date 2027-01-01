import '../models/tool.dart';
import '../models/quiz_question.dart';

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

final List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    question: 'ما هي الأداة المستخدمة لاستكشاف الشبكة وفحص المنافذ المفتوحة؟',
    options: ['Nmap', 'Autopsy', 'Maltego', 'Burp Suite'],
    correctIndex: 0,
    explanation: 'Nmap هي الأداة الأساسية لمسح المنافذ واستكشاف الشبكات.',
  ),
  QuizQuestion(
    question: 'أي أداة تُستخدم لتحليل حزم الشبكة؟',
    options: ['Metasploit', 'Wireshark', 'John the Ripper', 'Kali Linux'],
    correctIndex: 1,
    explanation: 'Wireshark تلتقط وتحلل حزم الشبكة بالتفصيل.',
  ),
  QuizQuestion(
    question: 'ما هي المنصة المخصصة لاختبار أمان تطبيقات الويب؟',
    options: ['Burp Suite', 'Nmap', 'Aircrack-ng', 'Autopsy'],
    correctIndex: 0,
    explanation: 'Burp Suite تُستخدم لاعتراض وتحليل حركة مرور الويب واختبار الثغرات.',
  ),
  QuizQuestion(
    question: 'أي إطار عمل يُستخدم لاختبار الاختراق واستغلال الثغرات في البيئات المعملية؟',
    options: ['Maltego', 'Wireshark', 'Metasploit', 'Kali Linux'],
    correctIndex: 2,
    explanation: 'Metasploit هو إطار عمل شهير لاختبار الاختراق.',
  ),
  QuizQuestion(
    question: 'ما هي التوزيعة المخصصة لاختبار الاختراق وتدقيق الأمان؟',
    options: ['Ubuntu', 'Kali Linux', 'Fedora', 'Debian'],
    correctIndex: 1,
    explanation: 'Kali Linux تحتوي على مئات الأدوات الأمنية المدمجة.',
  ),
  QuizQuestion(
    question: 'ما هي الأداة المستخدمة لاختبار قوة كلمات المرور؟',
    options: ['John the Ripper', 'Nmap', 'Burp Suite', 'Wireshark'],
    correctIndex: 0,
    explanation: 'John the Ripper تكسر كلمات المرور الضعيفة لاختبار قوتها.',
  ),
  QuizQuestion(
    question: 'أي أداة تُعد منصة للاستخبارات مفتوحة المصدر (OSINT)؟',
    options: ['Autopsy', 'Maltego', 'Aircrack-ng', 'Metasploit'],
    correctIndex: 1,
    explanation: 'Maltego تحلل العلاقات والمعلومات المتاحة علناً.',
  ),
  QuizQuestion(
    question: 'أي أداة تُستخدم في التحليل الجنائي الرقمي؟',
    options: ['Autopsy', 'Burp Suite', 'Nmap', 'John the Ripper'],
    correctIndex: 0,
    explanation: 'Autopsy منصة جنائية رقمية لفحص الأدلة.',
  ),
  QuizQuestion(
    question: 'ما هي مجموعة الأدوات المخصصة لتدقيق أمان شبكات Wi-Fi؟',
    options: ['Wireshark', 'Aircrack-ng', 'Maltego', 'Kali Linux'],
    correctIndex: 1,
    explanation: 'Aircrack-ng تُستخدم لاختبار أمان شبكات Wi-Fi.',
  ),
];
