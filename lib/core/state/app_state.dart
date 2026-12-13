import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

import '../../data/models/farm.dart';
import '../../data/models/post.dart';
import '../../data/models/product.dart';
import '../../data/models/records.dart';
import '../../data/models/user.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/seed/farm_seed.dart';
import '../../data/seed/misc_seed.dart';
import '../../data/seed/products_seed.dart';
import '../utils/formatters.dart';
import '../../data/models/business_tools.dart';
import '../../data/seed/business_tools_seed.dart';
import '../../data/services/app_storage.dart';
import '../../data/services/codecs.dart';

/// Central, dependency-free application state.
///
/// Uses a plain [ChangeNotifier] because the surface is small enough that a
/// third-party state manager would add cost without value.
class AppState extends ChangeNotifier {
  AppState({
    CatalogRepository repository = const CatalogRepository(),
    bool signedIn = false,
<<<<<<< Updated upstream
  }) : _repo = repository,
       _signedIn = signedIn,
       _posts = repository.seededPosts,
       _favorites = {'54 712 884', '76 330 512'};
=======
    AppStorage? storage,
  })  : _repo = repository,
        _storage = storage,
        _signedIn = signedIn,
        _posts = repository.seededPosts,
        _favorites = {'54 712 884', '76 330 512'} {
    _restore();
  }

  final AppStorage? _storage;
  bool _savePending = false;
>>>>>>> Stashed changes

  final CatalogRepository _repo;

  bool _signedIn;
  bool _onboarded = false;
  String _phone = userProfileSeed.phone;
  UserProfile _user = userProfileSeed;
  Farm _farm = farmSeed();
  List<FarmExpense>? _expenses;
  final List<Product> _listings = [
    mkP(
      '12 418 900',
      'Nyanya za Chamwino',
      'mboga',
      'nyanya',
      'Nyanya',
      1350,
      'kilo',
      'Baraka John Mwakyusa',
      'Mkulima binafsi',
      'Chamwino',
      'Dodoma',
      'Tenga 25kg · 10 yapo',
      'vegetables.jpg',
      desc: 'Nyanya mbichi zilizovunwa shamba la Baraka, Chamwino.',
      verified: true,
      organic: true,
      views: 42,
      reviews: 3,
    ),
  ];
  final List<CommunityPost> _posts;
  final List<AppNotification> _notifications = [...notificationsSeed];
  final Set<String> _favorites;
  final List<String> _recentlyViewed = [];
  final List<FarmActivity> _extraActivities = [];
  final Set<String> _followedExperts = {};
  List<FarmHarvest> _harvests = const [];
  List<FarmSale> _sales = const [];
  Locale _locale = const Locale('sw');
  bool _loaded = false;

  final List<FarmSale> _sales = [];
  final List<FarmHarvest> _harvests = [];
  final List<Conversation> _conversations = [];
  final Set<String> _following = {};
  final Set<String> _removedActivities = {};

  List<FarmSale> get sales => List.unmodifiable(_sales);
  List<FarmHarvest> get harvests => List.unmodifiable(_harvests);
  List<Conversation> get conversations => List.unmodifiable(_conversations);
  bool isFollowing(String name) => _following.contains(name);

  final List<AgriReceipt> _receipts = [...initialReceiptsSeed];
  final List<PriceWatchAlert> _priceAlerts = [...initialPriceAlertsSeed];
  final Set<String> _removedGuides = {};
  final Map<String, bool> _settings = {};

  List<AgriReceipt> get receipts => List.unmodifiable(_receipts);
  List<PriceWatchAlert> get priceAlerts => List.unmodifiable(_priceAlerts);
  bool isGuideSaved(String id) => !_removedGuides.contains(id);
  bool setting(String key, {bool fallback = false}) =>
      _settings[key] ?? fallback;

  CatalogRepository get repo => _repo;

  bool get signedIn => _signedIn;
  bool get onboarded => _onboarded;
  String get phone => _phone;
  UserProfile get user => _user;
  Locale get locale => _locale;
  bool get localeLoaded => _loaded;

  Farm get farm => Farm(
<<<<<<< HEAD
    name: _farm.name,
    region: _farm.region,
    ward: _farm.ward,
    sizeHa: _farm.sizeHa,
    crops: _farm.crops,
    livestock: _farm.livestock,
    goal: _farm.goal,
    monthlySales: _farm.monthlySales,
    tasks: _farm.tasks,
    activities: _extraActivities.isEmpty
        ? _farm.activities
        : [..._extraActivities, ..._farm.activities],
    expenses: _expenses ?? _farm.expenses,
    harvests: _harvests,
    sales: _sales,
    registered: _farm.registered,
  );
=======
        name: _farm.name,
        region: _farm.region,
        ward: _farm.ward,
        sizeHa: _farm.sizeHa,
        crops: _farm.crops,
        livestock: _farm.livestock,
        goal: _farm.goal,
        monthlySales: _sales.fold(
          _farm.monthlySales,
          (sum, sale) => sum + sale.amount,
        ),
        tasks: _farm.tasks,
        activities: [..._extraActivities, ..._farm.activities]
            .where((a) => !_removedActivities.contains(a.id))
            .toList(),
        expenses: _expenses ?? _farm.expenses,
        registered: _farm.registered,
      );
>>>>>>> 563c58f (ui improved)

  List<Product> get products => [..._listings, ..._repo.products];
  List<Product> get myListings => List.unmodifiable(_listings);
  List<CommunityPost> get posts => List.unmodifiable(_posts);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  int get unreadNotifications =>
      _notifications.where((item) => !item.read).length;
  List<Product> get favoriteProducts =>
      products.where((p) => _favorites.contains(p.id)).toList();
  List<Product> get recentlyViewedProducts {
    final items = <Product>[];
    for (final id in _recentlyViewed) {
      final match = products.where((p) => p.id == id);
      if (match.isNotEmpty) items.add(match.first);
    }
    return items;
  }

  int get favoriteCount => _favorites.length;
  Set<String> get followedExperts => Set.unmodifiable(_followedExperts);

  Future<void> loadPersistedData() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final language = prefs.getString('mkulima.language');
    _locale = Locale(language == 'en' ? 'en' : 'sw');

    final harvestJson = prefs.getString('mkulima.harvests');
    if (harvestJson != null) {
      _harvests = (jsonDecode(harvestJson) as List).map((item) {
        final value = item as Map<String, dynamic>;
        return FarmHarvest(
          id: value['id'] as String,
          crop: value['crop'] as String,
          quantity: (value['quantity'] as num).toDouble(),
          unit: value['unit'] as String,
          date: value['date'] as String,
        );
      }).toList();
    }
    final saleJson = prefs.getString('mkulima.sales');
    if (saleJson != null) {
      _sales = (jsonDecode(saleJson) as List).map((item) {
        final value = item as Map<String, dynamic>;
        return FarmSale(
          id: value['id'] as String,
          title: value['title'] as String,
          quantity: (value['quantity'] as num).toDouble(),
          unit: value['unit'] as String,
          amount: (value['amount'] as num).toDouble(),
          date: value['date'] as String,
        );
      }).toList();
    }
    _followedExperts.addAll(
      prefs.getStringList('mkulima.followedExperts') ?? [],
    );
    final farmJson = prefs.getString('mkulima.farm');
    if (farmJson != null) {
      final value = jsonDecode(farmJson) as Map<String, dynamic>;
      final tasks = ((value['tasks'] ?? []) as List).map((item) {
        final task = item as Map<String, dynamic>;
        return FarmTask(
          id: task['id'] as String,
          title: task['title'] as String,
          due: task['due'] as String,
          type: task['type'] as String,
          done: task['done'] as bool? ?? false,
        );
      }).toList();
      final expenses = ((value['expenses'] ?? []) as List).map((item) {
        final expense = item as Map<String, dynamic>;
        return FarmExpense(
          id: expense['id'] as String,
          title: expense['title'] as String,
          category: expense['category'] as String,
          amount: (expense['amount'] as num).toDouble(),
          date: expense['date'] as String,
        );
      }).toList();
      final activities = ((value['activities'] ?? []) as List).map((item) {
        final activity = item as Map<String, dynamic>;
        return FarmActivity(
          id: activity['id'] as String,
          title: activity['title'] as String,
          date: activity['date'] as String,
          type: activity['type'] as String,
          note: activity['note'] as String?,
        );
      }).toList();
      _expenses = expenses;
      _extraActivities
        ..clear()
        ..addAll(activities);
      _farm = _farm.copyWith(tasks: tasks);
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = Locale(locale.languageCode == 'en' ? 'en' : 'sw');
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('mkulima.language', _locale.languageCode);
  }

  Future<void> _saveFarmData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'mkulima.farm',
      jsonEncode({
        'tasks': _farm.tasks
            .map(
              (task) => {
                'id': task.id,
                'title': task.title,
                'due': task.due,
                'type': task.type,
                'done': task.done,
              },
            )
            .toList(),
        'expenses': (_expenses ?? _farm.expenses)
            .map(
              (expense) => {
                'id': expense.id,
                'title': expense.title,
                'category': expense.category,
                'amount': expense.amount,
                'date': expense.date,
              },
            )
            .toList(),
        'activities': _extraActivities
            .map(
              (activity) => {
                'id': activity.id,
                'title': activity.title,
                'date': activity.date,
                'type': activity.type,
                'note': activity.note,
              },
            )
            .toList(),
      }),
    );
  }

  bool isFollowingExpert(String author) => _followedExperts.contains(author);

  Future<void> toggleExpertFollow(String author) async {
    if (!_followedExperts.add(author)) _followedExperts.remove(author);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'mkulima.followedExperts',
      _followedExperts.toList(),
    );
  }

  void completeOnboarding() {
    _onboarded = true;
    notifyListeners();
  }

  void signIn(String phone) {
    _phone = phone;
    _signedIn = true;
    notifyListeners();
  }

  void signOut() {
    _signedIn = false;
    notifyListeners();
  }

  void updateProfile(UserProfile profile) {
    _user = profile;
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.contains(id);

  void toggleFavorite(String id) {
    if (!_favorites.remove(id)) _favorites.add(id);
    notifyListeners();
  }

  void markViewed(String id) {
    _recentlyViewed
      ..remove(id)
      ..insert(0, id);
    if (_recentlyViewed.length > 8) _recentlyViewed.removeLast();
    notifyListeners();
  }

  void addProduct(Product product) {
    _listings.insert(0, product);
    notifyListeners();
  }

  void removeProduct(String id) {
    _listings.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  void updateProduct(Product updated) {
    final index = _listings.indexWhere((p) => p.id == updated.id);
    if (index >= 0) {
      _listings[index] = updated;
      notifyListeners();
    }
  }

  void addPost(CommunityPost post) {
    _posts.insert(0, post);
    notifyListeners();
  }

  void toggleLike(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index < 0) return;
    final post = _posts[index];
    final liked = !post.liked;
    _posts[index] = post.copyWith(
      liked: liked,
      likes: post.likes + (liked ? 1 : -1),
    );
    notifyListeners();
  }

  void addComment(String postId, CommunityComment comment) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index < 0) return;
    final post = _posts[index];
    _posts[index] = post.copyWith(comments: [...post.comments, comment]);
    notifyListeners();
  }

  void toggleTask(String taskId) {
    final tasks = [
      for (final task in _farm.tasks)
        task.id == taskId ? task.copyWith(done: !task.done) : task,
    ];
    _farm = _farm.copyWith(tasks: tasks);
    notifyListeners();
    _saveFarmData();
  }

  void addExpense(FarmExpense expense) {
    _expenses = [...(_expenses ?? _farm.expenses), expense];
    notifyListeners();
    _saveFarmData();
  }

  void addActivity(FarmActivity activity) {
    _extraActivities.insert(0, activity);
    notifyListeners();
    _saveFarmData();
  }

  Future<void> addHarvest(FarmHarvest harvest) async {
    _harvests = [harvest, ..._harvests];
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'mkulima.harvests',
      jsonEncode(
        _harvests
            .map(
              (item) => {
                'id': item.id,
                'crop': item.crop,
                'quantity': item.quantity,
                'unit': item.unit,
                'date': item.date,
              },
            )
            .toList(),
      ),
    );
    await _saveFarmData();
  }

  Future<void> addSale(FarmSale sale) async {
    _sales = [sale, ..._sales];
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'mkulima.sales',
      jsonEncode(
        _sales
            .map(
              (item) => {
                'id': item.id,
                'title': item.title,
                'quantity': item.quantity,
                'unit': item.unit,
                'amount': item.amount,
                'date': item.date,
              },
            )
            .toList(),
      ),
    );
    await _saveFarmData();
  }

  void registerFarm(Farm farm) {
    _farm = farm;
    _expenses = farm.expenses;
    _extraActivities.clear();
    _removedActivities.clear();
    _sales.clear();
    _harvests.clear();
    notifyListeners();
  }

  void addTask(FarmTask task) {
    _farm = _farm.copyWith(tasks: [task, ..._farm.tasks]);
    notifyListeners();
  }

  void removeTask(String id) {
    _farm = _farm.copyWith(
      tasks: _farm.tasks.where((t) => t.id != id).toList(),
    );
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses =
        (_expenses ?? _farm.expenses).where((e) => e.id != id).toList();
    notifyListeners();
  }

  void removeActivity(String id) {
    _removedActivities.add(id);
    notifyListeners();
  }

  void addSale(FarmSale sale) {
    _sales.insert(0, sale);
    notifyListeners();
  }

  void removeSale(String id) {
    _sales.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  void addHarvest(FarmHarvest harvest) {
    _harvests.insert(0, harvest);
    notifyListeners();
  }

  void removeHarvest(String id) {
    _harvests.removeWhere((h) => h.id == id);
    notifyListeners();
  }

  /// Starts or continues the conversation about [product]; returns its id.
  String sendMessage(Product product, String text) {
    final id = 'chat-${product.id}';
    if (_conversations.every((c) => c.id != id)) {
      _conversations.insert(
        0,
        Conversation(
          id: id,
          productName: product.name,
          sellerName: product.sellerName,
          sellerPhone: product.sellerPhone,
          messages: const [],
        ),
      );
    }
    replyTo(id, text);
    return id;
  }

  void replyTo(String conversationId, String text) {
    final index = _conversations.indexWhere((c) => c.id == conversationId);
    if (index < 0) return;
    final chat = _conversations.removeAt(index);
    _conversations.insert(
      0,
      Conversation(
        id: chat.id,
        productName: chat.productName,
        sellerName: chat.sellerName,
        sellerPhone: chat.sellerPhone,
        messages: [
          ...chat.messages,
          ChatMessage(text: text, time: todayLabel()),
        ],
      ),
    );
    notifyListeners();
  }

  void addReceipt(AgriReceipt receipt) {
    _receipts.insert(0, receipt);
    notifyListeners();
  }

  void addPriceAlert(PriceWatchAlert alert) {
    _priceAlerts.add(alert);
    notifyListeners();
  }

  void togglePriceAlert(String id) {
    final index = _priceAlerts.indexWhere((a) => a.id == id);
    if (index < 0) return;
    final a = _priceAlerts[index];
    _priceAlerts[index] = PriceWatchAlert(
      id: a.id,
      cropName: a.cropName,
      market: a.market,
      targetPrice: a.targetPrice,
      condition: a.condition,
      currentPrice: a.currentPrice,
      active: !a.active,
    );
    notifyListeners();
  }

  void toggleGuideSaved(String id) {
    if (!_removedGuides.remove(id)) _removedGuides.add(id);
    notifyListeners();
  }

  void setSetting(String key, bool value) {
    _settings[key] = value;
    notifyListeners();
  }

  // ── Persistence ────────────────────────────────────────────────────────────

  /// Every change is saved; several changes in one frame cost one write.
  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_storage == null || _savePending) return;
    _savePending = true;
    scheduleMicrotask(_save);
  }

  Future<void> _save() async {
    _savePending = false;
    try {
      await _storage!.write(_snapshot());
    } on Object catch (error) {
      debugPrint('Could not save state: $error');
    }
  }

  Json _snapshot() => {
        'signedIn': _signedIn,
        'onboarded': _onboarded,
        'phone': _phone,
        'user': _user.toJson(),
        'farm': _farm.toJson(),
        'expenses': _expenses == null
            ? null
            : _farm.copyWith(expenses: _expenses).toJson()['expenses'],
        'activities':
            _farm.copyWith(activities: _extraActivities).toJson()['activities'],
        'removedActivities': _removedActivities.toList(),
        'listings': [for (final p in _listings) p.toJson()],
        'posts': [for (final p in _posts) p.toJson()],
        'readNotifications': [
          for (final n in _notifications)
            if (n.read) n.id,
        ],
        'favorites': _favorites.toList(),
        'recentlyViewed': _recentlyViewed,
        'sales': [for (final s in _sales) s.toJson()],
        'harvests': [for (final h in _harvests) h.toJson()],
        'conversations': [for (final c in _conversations) c.toJson()],
        'following': _following.toList(),
        'receipts': [for (final r in _receipts) r.toJson()],
        'priceAlerts': [for (final a in _priceAlerts) a.toJson()],
        'removedGuides': _removedGuides.toList(),
        'settings': _settings,
      };

  void _restore() {
    final data = _storage?.read();
    if (data == null) return;
    try {
      // Decode everything first so bad data cannot leave a half-loaded state.
      final user = userFromJson(data['user'] as Json);
      final farm = farmFromJson(data['farm'] as Json);
      final expenses = data['expenses'] == null
          ? null
          : farmFromJson({...data['farm'] as Json, 'expenses': data['expenses']})
              .expenses;
      final activities = farmFromJson(
        {...data['farm'] as Json, 'activities': data['activities']},
      ).activities;
      final listings = decodeList(data['listings'], productFromJson);
      final posts = decodeList(data['posts'], postFromJson);
      final sales = decodeList(data['sales'], saleFromJson);
      final harvests = decodeList(data['harvests'], harvestFromJson);
      final chats = decodeList(data['conversations'], conversationFromJson);
      final receipts = decodeList(data['receipts'], receiptFromJson);
      final alerts = decodeList(data['priceAlerts'], priceAlertFromJson);
      final read = decodeStrings(data['readNotifications']).toSet();
      final favorites = decodeStrings(data['favorites']);
      final viewed = decodeStrings(data['recentlyViewed']);
      final removedActivities = decodeStrings(data['removedActivities']);
      final following = decodeStrings(data['following']);
      final removedGuides = decodeStrings(data['removedGuides']);
      final settings = (data['settings'] as Json).cast<String, bool>();
      final signedIn = data['signedIn'] as bool;
      final onboarded = data['onboarded'] as bool;
      final phone = data['phone'] as String;

      _signedIn = signedIn;
      _onboarded = onboarded;
      _phone = phone;
      _user = user;
      _farm = farm;
      _expenses = expenses;
      _extraActivities.addAll(activities);
      _removedActivities.addAll(removedActivities);
      _listings
        ..clear()
        ..addAll(listings);
      _posts
        ..clear()
        ..addAll(posts);
      for (var i = 0; i < _notifications.length; i++) {
        if (read.contains(_notifications[i].id)) {
          _notifications[i] = _notifications[i].copyWith(read: true);
        }
      }
      _favorites
        ..clear()
        ..addAll(favorites);
      _recentlyViewed.addAll(viewed);
      _sales.addAll(sales);
      _harvests.addAll(harvests);
      _conversations.addAll(chats);
      _following.addAll(following);
      _receipts
        ..clear()
        ..addAll(receipts);
      _priceAlerts
        ..clear()
        ..addAll(alerts);
      _removedGuides.addAll(removedGuides);
      _settings.addAll(settings);
    } on Object catch (error) {
      debugPrint('Ignoring unreadable saved state: $error');
    }
  }

  void toggleFollow(String name) {
    if (!_following.remove(name)) _following.add(name);
    notifyListeners();
    _saveFarmData();
  }

  void markNotificationRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index < 0) return;
    _notifications[index] = _notifications[index].copyWith(read: true);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(read: true);
    }
    notifyListeners();
  }

  List<Product> filter(ProductFilter filter) {
    var result = products.where((p) {
      if (filter.categoryId != null && p.categoryId != filter.categoryId) {
        return false;
      }
      if (filter.subcategoryId != null &&
          p.subcategoryId != filter.subcategoryId) {
        return false;
      }
      if (filter.region != null && p.region != filter.region) return false;
      if (filter.maxPrice != null && p.price > filter.maxPrice!) return false;
      if (filter.availableOnly && !p.available) return false;
      if (filter.verifiedOnly && !p.verified) return false;
      if (filter.query.trim().isNotEmpty) {
        final q = filter.query.toLowerCase();
        final matches =
            p.name.toLowerCase().contains(q) ||
            p.subcategoryName.toLowerCase().contains(q) ||
            p.sellerName.toLowerCase().contains(q) ||
            p.region.toLowerCase().contains(q);
        if (!matches) return false;
      }
      return true;
    }).toList();

    switch (filter.sort) {
      case ProductSort.newest:
        break;
      case ProductSort.priceLow:
        result.sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceHigh:
        result.sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.popular:
        result.sort((a, b) => b.views.compareTo(a.views));
    }
    return result;
  }
}

/// Exposes [AppState] to the widget tree and rebuilds dependants on change.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope is missing above this widget.');
    return scope!.notifier!;
  }

  /// Reads state without subscribing to rebuilds (for callbacks).
  static AppState read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope is missing above this widget.');
    return scope!.notifier!;
  }
}
