import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/tool.dart';
import '../services/termux_bridge.dart';

class ToolDetailScreen extends StatefulWidget {
  final Tool tool;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;

  const ToolDetailScreen({
    super.key,
    required this.tool,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  @override
  State<ToolDetailScreen> createState() => _ToolDetailScreenState();
}

class _ToolDetailScreenState extends State<ToolDetailScreen> {
  bool _busy = false;

  bool get _termuxSupported => const {
        'Nmap', 'Wireshark', 'John the Ripper', 'Metasploit', 'Kali Linux', 'Aircrack-ng'
      }.contains(widget.tool.name);

  Future<void> _openLink() async {
    final uri = Uri.tryParse(widget.tool.learnUrl);
    if (uri == null || !uri.hasScheme) return;
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && mounted) _message('تعذر فتح رابط التدريب. تحقق من الإنترنت.');
    } catch (_) {
      if (mounted) _message('حدث خطأ أثناء فتح رابط التدريب.');
    }
  }

  void _message(String text, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      backgroundColor: error ? Colors.red.shade700 : null,
      duration: const Duration(seconds: 5),
    ));
  }

  Future<String?> _askForTarget() async {
    final controller = TextEditingController(text: '192.168.1.1');
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('فحص جهاز داخل شبكتك'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'عنوان IPv4 الخاص',
            hintText: '192.168.1.1',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: const Text('متابعة')),
        ],
      ),
    );
    controller.dispose();
    return value;
  }

  Future<void> _runInTermux() async {
    if (!_termuxSupported) {
      _message('هذه الأداة تحتاج بيئة حاسوب أو خدمة خارجية، وليست قابلة للتشغيل محلياً على Android عبر Termux.');
      return;
    }
    String target = '';
    if (widget.tool.name == 'Nmap') {
      final entered = await _askForTarget();
      if (entered == null || entered.isEmpty || !mounted) return;
      target = entered;
    }

    setState(() => _busy = true);
    final installed = await TermuxBridge.isInstalled();
    if (!installed) {
      if (mounted) {
        setState(() => _busy = false);
        _message('Termux غير مثبت. ثبّت التطبيق وافتحه مرة واحدة ثم أكمل الإعداد.', error: true);
      }
      return;
    }

    final permission = await TermuxBridge.requestRunPermission();
    if (!permission) {
      if (mounted) {
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('صلاحية التشغيل مطلوبة'),
            content: const Text('وافق على نافذة صلاحية تشغيل الأوامر التي يعرضها Android. إذا رفضت الصلاحية سابقاً، افتح إعدادات التطبيق واسمح بصلاحية RUN_COMMAND ثم أعد المحاولة.'),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
          ),
        );
      }
      return;
    }

    final response = await TermuxBridge.runTool(tool: widget.tool.name, target: target);
    if (mounted) {
      setState(() => _busy = false);
      _message(response['message']?.toString() ?? 'انتهى الطلب.', error: response['ok'] != true);
    }
  }

  Future<void> _openTermux() async {
    final ok = await TermuxBridge.openTermux();
    if (mounted && !ok) _message('لم يتم العثور على Termux. ثبّته أولاً.', error: true);
  }

  @override
  Widget build(BuildContext context) {
    final tool = widget.tool;
    return Scaffold(
      appBar: AppBar(
        title: Text(tool.name),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          if (widget.onToggleFavorite != null)
            IconButton(
              icon: Icon(widget.isFavorite ? Icons.star : Icons.star_border,
                  color: widget.isFavorite ? Colors.amber : Colors.white),
              onPressed: widget.onToggleFavorite,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(tool.arabicName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerRight, child: Chip(label: Text(tool.category))),
          const SizedBox(height: 12),
          const Text('الوصف:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(tool.description),
          const SizedBox(height: 12),
          const Text('الاستخدام التعليمي:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(tool.usage),
          const SizedBox(height: 22),
          if (_termuxSupported) ...[
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _busy ? null : _runInTermux,
                icon: _busy
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.terminal),
                label: Text(_busy ? 'جارٍ الإرسال إلى Termux...' : 'تشغيل عبر Termux'),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _openTermux,
              icon: const Icon(Icons.open_in_new),
              label: const Text('فتح Termux'),
            ),
          ],
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _openLink,
            icon: const Icon(Icons.school),
            label: const Text('افتح منصة التدريب والتعلّم'),
          ),
          const SizedBox(height: 16),
          _infoCard(
            title: 'إعداد الربط لأول مرة',
            text: 'ثبّت Termux من مصدر موثوق وافتحه مرة واحدة. داخل Termux نفّذ:\n\npkg update && pkg upgrade\npkg install nmap john aircrack-ng proot-distro\n\nثم أنشئ ملف الإعدادات بالأمر:\nmkdir -p ~/.termux && echo "allow-external-apps=true" >> ~/.termux/termux.properties\n\nأغلق Termux وافتحه مجدداً. لا تكتب سطر AndroidManifest داخل Termux؛ هذا السطر يضاف في مشروع Android فقط. ارجع إلى CyberLearn واضغط تشغيل عبر Termux، ثم وافق على طلب الصلاحية. لا يكفي تثبيت الحزمة وحده.',
          ),
          const SizedBox(height: 12),
          _infoCard(
            title: 'حدود التشغيل على الهاتف',
            text: 'Wireshark المكتبي وBurp Suite وMaltego وAutopsy ليست تطبيقات Android أصلية. قد تتوفر بدائل أو واجهات ويب، لكن لا يعني ذلك أن وظائف النسخة المكتبية تعمل على الهاتف. يحتاج Kali إلى تثبيت توزيعة داخل proot-distro أولاً. لا تشغّل الفحص إلا على أجهزتك أو شبكة لديك تصريح باختبارها.',
          ),
        ],
      ),
    );
  }

  Widget _infoCard({required String title, required String text}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          SelectableText(text, style: const TextStyle(height: 1.6)),
        ]),
      ),
    );
  }
}
