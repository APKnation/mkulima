import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/mk_button.dart';
import '../../core/widgets/mk_card.dart';
import '../../data/models/farm.dart';
import '../../data/models/records.dart';
import 'farm_screen.dart';
import '../../core/widgets/mk_alert.dart';

/// Full farm ledger: tasks, activities, expenses, harvests and sales.
class FarmRecordsScreen extends StatefulWidget {
  const FarmRecordsScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<FarmRecordsScreen> createState() => _FarmRecordsScreenState();
}

class _FarmRecordsScreenState extends State<FarmRecordsScreen>
    with SingleTickerProviderStateMixin {
  static const _tabs = ['Kazi', 'Shughuli', 'Gharama', 'Mavuno', 'Mauzo'];
  static const _actions = [
    'Ongeza kazi',
    'Ongeza shughuli',
    'Ongeza gharama',
    'Rekodi mavuno',
    'Rekodi mauzo',
  ];

  late final TabController _controller = TabController(
    length: _tabs.length,
    vsync: this,
    initialIndex: widget.initialTab,
  )..addListener(() => setState(() {}));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    final Widget sheet = switch (_controller.index) {
      0 => const _RecordForm(kind: _FormKind.task),
      1 => const AddActivitySheet(),
      2 => const AddExpenseSheet(),
      3 => const _RecordForm(kind: _FormKind.harvest),
      _ => const _RecordForm(kind: _FormKind.sale),
    };
    showAppSheet(context, child: sheet);
  }

  Future<void> _delete(String title, VoidCallback remove) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Futa rekodi?',
      message: '"$title" itaondolewa kabisa.',
      confirmLabel: 'Futa',
      destructive: true,
    );
    if (confirmed && mounted) {
      await runAction(
        context,
        loading: 'Inafuta…',
        action: remove,
        success: 'Rekodi imefutwa',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final farm = state.farm;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kumbukumbu za shamba'),
        bottom: TabBar(
          controller: _controller,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [for (final tab in _tabs) Tab(text: tab)],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.sm,
            AppSpacing.page,
            AppSpacing.md,
          ),
          child: MkButton(
            label: _actions[_controller.index],
            icon: Icons.add_rounded,
            onPressed: _add,
          ),
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          _RecordList(
            emptyTitle: 'Hakuna kazi bado',
            emptyMessage: 'Ongeza kazi ili upate kumbusho la shambani.',
            rows: [
              for (final task in farm.tasks)
                _RecordRow(
                  icon: task.done
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  title: task.title,
                  subtitle: task.due,
                  onTap: () => state.toggleTask(task.id),
                  onDelete: () =>
                      _delete(task.title, () => state.removeTask(task.id)),
                ),
            ],
          ),
          _RecordList(
            emptyTitle: 'Hakuna shughuli bado',
            emptyMessage: 'Rekodi kupanda, palizi, chanjo na kazi nyingine.',
            rows: [
              for (final FarmActivity activity in farm.activities)
                _RecordRow(
                  icon: Icons.event_note_rounded,
                  title: activity.title,
                  subtitle:
                      '${activity.date}${activity.note == null ? '' : ' · ${activity.note}'}',
                  onDelete: () => _delete(
                    activity.title,
                    () => state.removeActivity(activity.id),
                  ),
                ),
            ],
          ),
          _RecordList(
            header: _Total(
              label: 'Jumla ya gharama',
              value: formatTsh(farm.totalExpenses),
              breakdown: _byCategory(farm.expenses),
            ),
            emptyTitle: 'Hakuna gharama bado',
            emptyMessage: 'Rekodi gharama ili ujue faida yako halisi.',
            rows: [
              for (final expense in farm.expenses)
                _RecordRow(
                  icon: Icons.receipt_long_outlined,
                  title: expense.title,
                  subtitle: '${expense.category} · ${expense.date}',
                  amount: formatTsh(expense.amount),
                  onDelete: () => _delete(
                    expense.title,
                    () => state.removeExpense(expense.id),
                  ),
                ),
            ],
          ),
          _RecordList(
            emptyTitle: 'Hakuna mavuno bado',
            emptyMessage: 'Rekodi kiasi ulichovuna kwa kila zao.',
            rows: [
              for (final harvest in state.harvests)
                _RecordRow(
                  icon: Icons.agriculture_rounded,
                  title: harvest.crop,
                  subtitle: harvest.date,
                  amount:
                      '${harvest.quantity % 1 == 0 ? harvest.quantity.toInt() : harvest.quantity} ${harvest.unit}',
                  onDelete: () => _delete(
                    harvest.crop,
                    () => state.removeHarvest(harvest.id),
                  ),
                ),
            ],
          ),
          _RecordList(
            emptyTitle: 'Hakuna mauzo yaliyorekodiwa',
            emptyMessage: 'Kila mauzo unayorekodi yanaongezwa kwenye faida.',
            rows: [
              for (final sale in state.sales)
                _RecordRow(
                  icon: Icons.payments_outlined,
                  title: sale.item,
                  subtitle: [
                    sale.quantity,
                    sale.buyer,
                    sale.date,
                  ].where((part) => part.isNotEmpty).join(' · '),
                  amount: formatTsh(sale.amount),
                  onDelete: () =>
                      _delete(sale.item, () => state.removeSale(sale.id)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Expense totals per category, largest first, as shares of the whole.
  static List<(String, double, double)> _byCategory(List<FarmExpense> items) {
    final totals = <String, double>{};
    for (final item in items) {
      totals[item.category] = (totals[item.category] ?? 0) + item.amount;
    }
    final sum = totals.values.fold<double>(0, (a, b) => a + b);
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return [
      for (final entry in sorted)
        (entry.key, entry.value, sum == 0 ? 0 : entry.value / sum),
    ];
  }
}

class _Total extends StatelessWidget {
  const _Total({
    required this.label,
    required this.value,
    required this.breakdown,
  });

  final String label;
  final String value;
  final List<(String, double, double)> breakdown;

  @override
  Widget build(BuildContext context) {
    return MkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.small),
          Text(value, style: AppText.h1),
          for (final (name, amount, share) in breakdown) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(child: Text(name, style: AppText.label)),
                Text(formatTsh(amount), style: AppText.label),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            LinearProgressIndicator(value: share, minHeight: 6),
          ],
        ],
      ),
    );
  }
}

class _RecordList extends StatelessWidget {
  const _RecordList({
    required this.rows,
    required this.emptyTitle,
    required this.emptyMessage,
    this.header,
  });

  final List<Widget> rows;
  final String emptyTitle;
  final String emptyMessage;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return Center(
        child: EmptyState(
          icon: Icons.note_add_outlined,
          title: emptyTitle,
          message: emptyMessage,
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.page),
      children: [
        if (header != null) ...[header!, const SizedBox(height: AppSpacing.md)],
        for (final row in rows) ...[
          row,
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}

class _RecordRow extends StatelessWidget {
  const _RecordRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onDelete,
    this.amount,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? amount;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return MkCard(
      onTap: onTap,
      shadow: AppShadows.soft,
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 4, 4, 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primaryDark),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.bodyStrong),
                Text(subtitle, style: AppText.small),
                if (amount != null) Text(amount!, style: AppText.label),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Futa',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}

enum _FormKind { task, harvest, sale }

/// One validated bottom-sheet form for tasks, harvests and sales.
class _RecordForm extends StatefulWidget {
  const _RecordForm({required this.kind});

  final _FormKind kind;

  @override
  State<_RecordForm> createState() => _RecordFormState();
}

class _RecordFormState extends State<_RecordForm> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _second = TextEditingController();
  final _third = TextEditingController();
  final _buyer = TextEditingController();

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    _third.dispose();
    _buyer.dispose();
    super.dispose();
  }

  static double? _number(String text) =>
      double.tryParse(text.replaceAll(',', '').trim());

  static String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Jaza sehemu hii' : null;

  static String? _positive(String? value) {
    final number = _number(value ?? '');
    return (number == null || !number.isFinite || number <= 0)
        ? 'Weka namba kubwa kuliko sifuri'
        : null;
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator = _required,
    bool numeric = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: TextFormField(
        controller: controller,
        validator: validator,
        maxLength: 80,
        keyboardType: numeric ? TextInputType.number : TextInputType.text,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: label, counterText: ''),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final state = AppScope.read(context);
    final id = '${widget.kind.name}-${DateTime.now().microsecondsSinceEpoch}';
    final navigator = Navigator.of(context);
    void record() {
    switch (widget.kind) {
      case _FormKind.task:
        state.addTask(
          FarmTask(
            id: id,
            title: _first.text.trim(),
            due: _second.text.trim(),
            type: 'nyingine',
          ),
        );
      case _FormKind.harvest:
        state.addHarvest(
          FarmHarvest(
            id: id,
            crop: _first.text.trim(),
            quantity: _number(_second.text)!,
            unit: _third.text.trim(),
            date: todayLabel(),
          ),
        );
      case _FormKind.sale:
        state.addSale(
          FarmSale(
            id: id,
            item: _first.text.trim(),
            quantity: _third.text.trim(),
            amount: _number(_second.text)!,
            buyer: _buyer.text.trim(),
            date: todayLabel(),
          ),
        );
    }
    }

    final done = await runAction(
      context,
      action: record,
      success: 'Rekodi imehifadhiwa',
    );
    if (done) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          0,
          AppSpacing.page,
          AppSpacing.xxl,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SheetHandle(),
              const SizedBox(height: AppSpacing.lg),
              SheetHeader(
                title: switch (widget.kind) {
                  _FormKind.task => 'Ongeza kazi',
                  _FormKind.harvest => 'Rekodi mavuno',
                  _FormKind.sale => 'Rekodi mauzo',
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              ...switch (widget.kind) {
                _FormKind.task => [
                    _field(_first, 'Kazi ya kufanya'),
                    _field(_second, 'Lini (mfano: Kesho asubuhi)'),
                  ],
                _FormKind.harvest => [
                    _field(_first, 'Zao'),
                    _field(_second, 'Kiasi',
                        validator: _positive, numeric: true),
                    _field(_third, 'Kipimo (mfano: gunia, kilo)'),
                  ],
                _FormKind.sale => [
                    _field(_first, 'Bidhaa uliyouza'),
                    _field(_second, 'Jumla ya fedha (TSh)',
                        validator: _positive, numeric: true),
                    _field(_third, 'Kiasi (hiari)', validator: null),
                    _field(_buyer, 'Mnunuzi (hiari)', validator: null),
                  ],
              },
              MkButton(label: 'Hifadhi', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
