import 'package:material_ui/material_ui.dart';

import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/ui_helpers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/mk_card.dart';
import '../farm/farm_records_screen.dart';

/// Money in and money out, as recorded by the farmer.
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  /// `null` shows everything, `true` sales only, `false` expenses only.
  bool? _income;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final rows = <({String title, String date, double amount, bool income})>[
      for (final sale in state.sales)
        (title: sale.item, date: sale.date, amount: sale.amount, income: true),
      for (final expense in state.farm.expenses.reversed)
        (
          title: expense.title,
          date: expense.date,
          amount: expense.amount,
          income: false,
        ),
    ].where((row) => _income == null || row.income == _income).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Historia ya miamala')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.page),
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final (value, label) in const [
                (null, 'Zote'),
                (true, 'Mauzo'),
                (false, 'Gharama'),
              ])
                FilterChip(
                  label: Text(label),
                  selected: _income == value,
                  onSelected: (_) => setState(() => _income = value),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (rows.isEmpty)
            EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'Hakuna miamala',
              message: 'Rekodi mauzo au gharama ili zionekane hapa.',
              actionLabel: 'Rekodi mauzo',
              onAction: () => pushScreen(
                context,
                const FarmRecordsScreen(initialTab: 4),
              ),
            ),
          for (final row in rows) ...[
            MkCard(
              shadow: AppShadows.soft,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Icon(
                    row.income
                        ? Icons.south_west_rounded
                        : Icons.north_east_rounded,
                    color: row.income ? AppColors.success : AppColors.danger,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(row.title, style: AppText.bodyStrong),
                        Text(row.date, style: AppText.small),
                      ],
                    ),
                  ),
                  Text(
                    '${row.income ? '+' : '−'} ${formatTsh(row.amount)}',
                    style: AppText.label.copyWith(
                      color: row.income ? AppColors.success : AppColors.danger,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}
