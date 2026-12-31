import 'package:material_ui/material_ui.dart';

import '../data/toxicity_records/toxicity_record.dart';
import '../models/scan_history_entry.dart';
import '../services/scan_history_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';

/// Displays persistent history of previous plant scans, confidence scores,
/// scan dates, and pet-specific toxicity status.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final ScanHistoryService _service = ScanHistoryService();
  List<ScanHistoryEntry> _entries = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _service.loadHistory();
    if (!mounted) return;
    setState(() {
      _entries = items;
      _isLoading = false;
    });
  }

  Future<void> _deleteEntry(String id) async {
    final updated = await _service.removeEntry(id);
    if (!mounted) return;
    setState(() => _entries = updated);
  }

  Future<void> _clearAll() async {
    await _service.clearHistory();
    if (!mounted) return;
    setState(() => _entries = const []);
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    final h = date.hour.toString().padLeft(2, '0');
    final min = date.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $h:$min';
  }

  (Color fg, Color bg, String label) _statusStyle(ToxicityStatus status) => switch (status) {
        ToxicityStatus.safe => (AppColors.safe, AppColors.safeBg, 'Safe'),
        ToxicityStatus.caution => (AppColors.caution, AppColors.cautionBg, 'Caution'),
        ToxicityStatus.toxic => (AppColors.toxic, AppColors.toxicBg, 'Toxic'),
        ToxicityStatus.deadly => (AppColors.toxic, AppColors.toxicBg, 'Deadly'),
        ToxicityStatus.unknown => (const Color(0xFF455A64), const Color(0xFFECEFF1), 'Unknown'),
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan History'),
        actions: [
          if (_entries.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Clear history',
              onPressed: _clearAll,
            ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _entries.isEmpty
                ? const EmptyState(
                    icon: Icons.history_rounded,
                    title: 'No scan history yet',
                    message: 'Your previous plant scans, confidence scores, and toxicity checks will appear here.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    itemCount: _entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spaceSm),
                    itemBuilder: (context, index) {
                      final entry = _entries[index];
                      final (fg, bg, label) = _statusStyle(entry.toxicityStatus);
                      final pct = (entry.confidence * 100).clamp(0, 100).toStringAsFixed(1);

                      return AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(entry.commonName, style: Theme.of(context).textTheme.titleMedium),
                                      if (entry.scientificName.isNotEmpty)
                                        Text(
                                          entry.scientificName,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                fontStyle: FontStyle.italic,
                                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  tooltip: 'Remove',
                                  onPressed: () => _deleteEntry(entry.id),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: AppTokens.spaceSm,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '${entry.petType.label}: $label',
                                    style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w700),
                                  ),
                                ),
                                Text(
                                  'Confidence: $pct%',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  _formatDate(entry.scannedAt),
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
