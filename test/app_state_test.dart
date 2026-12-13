import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:mkulima/core/state/app_state.dart';
import 'package:mkulima/data/models/records.dart';
import 'package:mkulima/data/services/app_storage.dart';

class _MemoryStorage implements AppStorage {
  String? raw;

  @override
  Map<String, dynamic>? read() =>
      raw == null ? null : jsonDecode(raw!) as Map<String, dynamic>;

  @override
  Future<void> write(Map<String, dynamic> data) async {
    raw = jsonEncode(data);
  }
}

void main() {
  test('state survives a restart', () async {
    final storage = _MemoryStorage();
    final first = AppState(storage: storage);
    final product = first.products.first;

    first.signIn('0712 000 000');
    first.sendMessage(product, 'Habari');
    first.removeExpense(first.farm.expenses.first.id);
    first.setSetting('dataSaver', true);
    await Future<void>.delayed(Duration.zero);

    final second = AppState(storage: storage);
    expect(second.signedIn, isTrue);
    expect(second.phone, '0712 000 000');
    expect(second.conversations.single.messages.single.text, 'Habari');
    expect(second.farm.expenses.length, first.farm.expenses.length);
    expect(second.products.length, first.products.length);
    expect(second.posts.length, first.posts.length);
    expect(second.setting('dataSaver'), isTrue);
  });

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
