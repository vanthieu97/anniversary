import 'package:material_ui/material_ui.dart';

import 'anniversary_dates.dart';
import 'anniversary_faces.dart';
import 'anniversary_theme.dart';

class AnniversaryPage extends StatefulWidget {
  const AnniversaryPage({
    super.key,
    required this.load,
    required this.save,
    required this.remove,
    this.onOpenSettings,
  });

  final Future<List<AnniversaryEntry>> Function() load;
  final Future<void> Function(AnniversaryEntry entry) save;
  final Future<void> Function(String id) remove;
  final VoidCallback? onOpenSettings;

  @override
  State<AnniversaryPage> createState() => _AnniversaryPageState();
}

class _AnniversaryPageState extends State<AnniversaryPage> {
  final _name = TextEditingController();
  final _scroll = ScrollController();
  List<AnniversaryEntry> _items = const [];
  DateTime? _date;
  String _icon = defaultFaceId;
  String? _editingId;
  String? _confirmId;
  String? _error;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _name.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    try {
      final items = await widget.load();
      if (!mounted) {
        return;
      }
      setState(() {
        _items = items;
        _ready = true;
        _error = null;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _ready = true;
        _error = 'Không đọc được sổ.';
      });
    }
  }

  void _resetForm() {
    _name.clear();
    _date = null;
    _icon = defaultFaceId;
    _editingId = null;
    _error = null;
  }

  Future<void> _pickDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? today,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      _date = DateTime(picked.year, picked.month, picked.day);
      _error = null;
    });
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    final date = _date;
    if (name.isEmpty || name.length > 80) {
      setState(() => _error = 'Nhập tên.');
      return;
    }
    if (date == null) {
      setState(() => _error = 'Chọn ngày.');
      return;
    }
    if (_editingId == null && _items.length >= 40) {
      setState(() => _error = 'Tối đa 40 ngày.');
      return;
    }
    final entry = AnniversaryEntry(
      id: _editingId ?? DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      date: toIsoDate(Ymd(date.year, date.month, date.day)),
      icon: _icon,
    );
    try {
      await widget.save(entry);
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() => _error = 'Không lưu được.');
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      final next = [..._items];
      final index = next.indexWhere((item) => item.id == entry.id);
      if (index >= 0) {
        next[index] = entry;
      } else {
        next.add(entry);
      }
      _items = next;
      _resetForm();
    });
  }

  void _startEdit(AnniversaryEntry item) {
    final parsed = parseIsoDate(item.date);
    setState(() {
      _editingId = item.id;
      _name.text = item.name;
      _date = parsed == null ? null : DateTime(parsed.y, parsed.m, parsed.d);
      _icon = item.icon;
      _confirmId = null;
      _error = null;
    });
    if (_scroll.hasClients) {
      _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _remove(String id) async {
    try {
      await widget.remove(id);
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() => _error = 'Không lưu được.');
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _items = _items.where((item) => item.id != id).toList();
      _confirmId = null;
      if (_editingId == id) {
        _resetForm();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = paletteOf(context);
    final today = todayInVietnam(DateTime.now());
    final cards = [
      for (final item in _items)
        if (parseIsoDate(item.date) case final start?)
          (item: item, count: countAnniversary(start, today)),
    ]..sort((a, b) {
      final byDay = a.count.daysUntilNext.compareTo(b.count.daysUntilNext);
      if (byDay != 0) {
        return byDay;
      }
      return a.item.name.compareTo(b.item.name);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kỷ niệm'),
        actions: [
          if (widget.onOpenSettings != null)
            IconButton(
              tooltip: 'Cài đặt',
              onPressed: widget.onOpenSettings,
              icon: const Icon(Icons.settings_outlined),
            ),
        ],
      ),
      body: ListView(
        controller: _scroll,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            'Nhớ từng ngày, mong từng ngày.',
            style: TextStyle(color: colors.muted),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _name,
            maxLength: 80,
            decoration: const InputDecoration(
              labelText: 'Tên',
              hintText: 'Ngày cưới',
              counterText: '',
            ),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) {
              if (_error != null) {
                setState(() => _error = null);
              }
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Ngày'),
            subtitle: Text(
              _date == null
                  ? 'Chọn ngày'
                  : formatDay(Ymd(_date!.year, _date!.month, _date!.day)),
            ),
            trailing: const Icon(Icons.calendar_today_outlined),
            onTap: _pickDate,
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final face in anniversaryFaces)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _FaceButton(
                      face: face,
                      selected: _icon == face.id,
                      onTap: () => setState(() => _icon = face.id),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton(
                onPressed: _submit,
                child: Text(_editingId == null ? 'Thêm' : 'Lưu'),
              ),
              if (_editingId != null)
                TextButton(onPressed: () => setState(_resetForm), child: const Text('Huỷ')),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: colors.expense)),
          ],
          const SizedBox(height: 16),
          if (!_ready)
            const Center(child: CircularProgressIndicator())
          else if (cards.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  const AnniversaryAvatar(icon: 'couple', size: 72),
                  const SizedBox(height: 8),
                  Text(
                    'Chưa có ngày nào.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.muted, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            )
          else
            for (final card in cards) ...[
              _AnniversaryCard(
                item: card.item,
                count: card.count,
                tone: anniversaryTones[
                    _items.indexWhere((row) => row.id == card.item.id) %
                        anniversaryTones.length
                ],
                confirming: _confirmId == card.item.id,
                onEdit: () => _startEdit(card.item),
                onAskRemove: () => setState(() => _confirmId = card.item.id),
                onCancelRemove: () => setState(() => _confirmId = null),
                onRemove: () => _remove(card.item.id),
              ),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

class _FaceButton extends StatelessWidget {
  const _FaceButton({
    required this.face,
    required this.selected,
    required this.onTap,
  });

  final AnniversaryFace face;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = paletteOf(context);
    return Material(
      color: selected ? colors.tint : colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? colors.accent : colors.line,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Center(child: AnniversaryAvatar(icon: face.id, size: 36)),
        ),
      ),
    );
  }
}

class _AnniversaryCard extends StatelessWidget {
  const _AnniversaryCard({
    required this.item,
    required this.count,
    required this.tone,
    required this.confirming,
    required this.onEdit,
    required this.onAskRemove,
    required this.onCancelRemove,
    required this.onRemove,
  });

  final AnniversaryEntry item;
  final AnniversaryCount count;
  final AnniversaryTone tone;
  final bool confirming;
  final VoidCallback onEdit;
  final VoidCallback onAskRemove;
  final VoidCallback onCancelRemove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = paletteOf(context);
    final wash = Color.alphaBlend(tone.accent.withValues(alpha: 0.18), colors.card);
    final today = count.daysUntilNext == 0;
    final progress = cycleProgress(count);
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [wash, colors.card],
            stops: const [0, 0.42],
          ),
          border: Border.all(color: colors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 4, color: tone.accent),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 8, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: wash,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: tone.accent.withValues(alpha: 0.45),
                            width: 1.5,
                          ),
                        ),
                        child: AnniversaryAvatar(icon: item.icon),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              formatDay(count.start),
                              style: TextStyle(color: colors.muted),
                            ),
                          ],
                        ),
                      ),
                      if (confirming) ...[
                        TextButton(onPressed: onRemove, child: const Text('Xóa')),
                        IconButton(
                          onPressed: onCancelRemove,
                          icon: const Icon(Icons.close),
                          tooltip: 'Huỷ',
                        ),
                      ] else ...[
                        IconButton(
                          onPressed: onEdit,
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Sửa',
                        ),
                        IconButton(
                          onPressed: onAskRemove,
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Xóa',
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (today)
                    Text(
                      'Hôm nay',
                      style: TextStyle(
                        color: colors.income,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    )
                  else
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: formatCount(count.daysUntilNext),
                            style: TextStyle(
                              color: colors.ink,
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(
                            text: ' ngày nữa',
                            style: TextStyle(
                              color: colors.muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (progress != null) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        minHeight: 6,
                        value: progress,
                        backgroundColor: colors.tint,
                        color: tone.accent,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        count.dayNumber == null
                            ? 'Chưa bắt đầu'
                            : 'Đã ${formatCount(count.dayNumber!)} ngày',
                        style: TextStyle(
                          color: colors.muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      if (count.yearsDone > 0)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: wash,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            child: Text(
                              'Tròn ${formatCount(count.yearsDone)} năm',
                              style: TextStyle(
                                color: tone.accent,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
