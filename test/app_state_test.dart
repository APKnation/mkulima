import 'package:flutter_test/flutter_test.dart';

import 'package:mkulima/core/state/app_state.dart';
import 'package:mkulima/data/models/records.dart';

void main() {
  test('a recorded sale raises monthly sales and can be removed', () {
    final state = AppState();
    final before = state.farm.monthlySales;

    state.addSale(
      const FarmSale(
        id: 's1',
        item: 'Mahindi',
        quantity: 'gunia 2',
        amount: 120000,
        date: 'leo',
      ),
    );
    expect(state.farm.monthlySales, before + 120000);

    state.removeSale('s1');
    expect(state.farm.monthlySales, before);
  });

  test('removed expenses and activities stay removed', () {
    final state = AppState();
    final expense = state.farm.expenses.first;
    final activity = state.farm.activities.first;

    state.removeExpense(expense.id);
    state.removeActivity(activity.id);

    expect(state.farm.expenses.any((e) => e.id == expense.id), isFalse);
    expect(state.farm.activities.any((a) => a.id == activity.id), isFalse);
  });

  test('messages about one product share a conversation', () {
    final state = AppState();
    final product = state.products.first;

    final first = state.sendMessage(product, 'Habari');
    final second = state.sendMessage(product, 'Bado ipo?');

    expect(first, second);
    expect(state.conversations.single.messages.length, 2);
  });
}
