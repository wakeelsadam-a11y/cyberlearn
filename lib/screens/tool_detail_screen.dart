import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/tool.dart';

class ToolDetailScreen extends StatelessWidget {
  final Tool tool;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;

  const ToolDetailScreen({
    super.key,
    required this.tool,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  Future<void> _openLink(BuildContext context) async {
    final uri = Uri.parse(tool.learnUrl);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر فتح الرابط')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tool.name),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          if (onToggleFavorite != null)
            IconButton(
              icon: Icon(
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : Colors.white,
              ),
              onPressed: onToggleFavorite,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tool.arabicName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Chip(label: Text(tool.category)),
            const SizedBox(height: 16),
            const Text('الوصف:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(tool.description),
            const SizedBox(height: 12),
            const Text(
              'الاستخدام التعليمي:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(tool.usage),
            const SizedBox(height: 24),
            InkWell(
              onTap: () => _openLink(context),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.school, color: Colors.indigo),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'اضغط للتدريب القانوني:\n${tool.learnUrl}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.indigo,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const Icon(Icons.open_in_new, color: Colors.indigo),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
