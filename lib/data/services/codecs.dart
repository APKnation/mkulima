// JSON conversion for everything the farmer can change.

import '../models/business_tools.dart';
import '../models/farm.dart';
import '../models/post.dart';
import '../models/product.dart';
import '../models/records.dart';
import '../models/user.dart';

typedef Json = Map<String, dynamic>;

List<T> decodeList<T>(Object? value, T Function(Json json) decode) => [
      for (final item in value! as List) decode(item as Json),
    ];

List<String> decodeStrings(Object? value) => (value! as List).cast<String>();

extension UserCodec on UserProfile {
  Json toJson() => {
        'name': name,
        'phone': phone,
        'email': email,
        'region': region,
        'ward': ward,
        'role': role,
        'joined': joined,
        'verified': verified,
        'interests': interests,
      };
}

UserProfile userFromJson(Json j) => UserProfile(
      name: j['name'] as String,
      phone: j['phone'] as String,
      email: j['email'] as String,
      region: j['region'] as String,
      ward: j['ward'] as String,
      role: j['role'] as String,
      joined: j['joined'] as String,
      verified: j['verified'] as bool,
      interests: decodeStrings(j['interests']),
    );

extension ProductCodec on Product {
  Json toJson() => {
        'id': id,
        'name': name,
        'categoryId': categoryId,
        'subcategoryId': subcategoryId,
        'subcategoryName': subcategoryName,
        'description': description,
        'unit': unit,
        'location': location,
        'region': region,
        'sellerName': sellerName,
        'sellerPhone': sellerPhone,
        'sellerType': sellerType,
        'quantityLabel': quantityLabel,
        'listedAt': listedAt,
        'imageAsset': imageAsset,
        'price': price,
        'rating': rating,
        'previousPrice': previousPrice,
        'minOrder': minOrder,
        'reviewCount': reviewCount,
        'views': views,
        'verified': verified,
        'negotiable': negotiable,
        'organic': organic,
        'available': available,
      };
}

Product productFromJson(Json j) => Product(
      id: j['id'] as String,
      name: j['name'] as String,
      categoryId: j['categoryId'] as String,
      subcategoryId: j['subcategoryId'] as String,
      subcategoryName: j['subcategoryName'] as String,
      description: j['description'] as String,
      unit: j['unit'] as String,
      location: j['location'] as String,
      region: j['region'] as String,
      sellerName: j['sellerName'] as String,
      sellerPhone: j['sellerPhone'] as String,
      sellerType: j['sellerType'] as String,
      quantityLabel: j['quantityLabel'] as String,
      listedAt: j['listedAt'] as String,
      imageAsset: j['imageAsset'] as String,
      price: (j['price'] as num).toDouble(),
      rating: (j['rating'] as num).toDouble(),
      previousPrice: (j['previousPrice'] as num?)?.toDouble(),
      minOrder: j['minOrder'] as int?,
      reviewCount: j['reviewCount'] as int,
      views: j['views'] as int,
      verified: j['verified'] as bool,
      negotiable: j['negotiable'] as bool,
      organic: j['organic'] as bool,
      available: j['available'] as bool,
    );

extension CommentCodec on CommunityComment {
  Json toJson() => {
        'id': id,
        'author': author,
        'role': role,
        'timeAgo': timeAgo,
        'text': text,
        'isExpert': isExpert,
      };
}

CommunityComment commentFromJson(Json j) => CommunityComment(
      id: j['id'] as String,
      author: j['author'] as String,
      role: j['role'] as String,
      timeAgo: j['timeAgo'] as String,
      text: j['text'] as String,
      isExpert: j['isExpert'] as bool,
    );

extension PostCodec on CommunityPost {
  Json toJson() => {
        'id': id,
        'author': author,
        'role': role,
        'location': location,
        'timeAgo': timeAgo,
        'content': content,
        'categoryLabel': categoryLabel,
        'type': type,
        'imageAsset': imageAsset,
        'comments': [for (final item in comments) item.toJson()],
        'likes': likes,
        'liked': liked,
        'isExpert': isExpert,
      };
}

CommunityPost postFromJson(Json j) => CommunityPost(
      id: j['id'] as String,
      author: j['author'] as String,
      role: j['role'] as String,
      location: j['location'] as String,
      timeAgo: j['timeAgo'] as String,
      content: j['content'] as String,
      categoryLabel: j['categoryLabel'] as String,
      type: j['type'] as String,
      imageAsset: j['imageAsset'] as String?,
      comments: decodeList(j['comments'], commentFromJson),
      likes: j['likes'] as int,
      liked: j['liked'] as bool,
      isExpert: j['isExpert'] as bool,
    );

extension TaskCodec on FarmTask {
  Json toJson() => {
        'id': id,
        'title': title,
        'due': due,
        'type': type,
        'done': done,
      };
}

FarmTask taskFromJson(Json j) => FarmTask(
      id: j['id'] as String,
      title: j['title'] as String,
      due: j['due'] as String,
      type: j['type'] as String,
      done: j['done'] as bool,
    );

extension ActivityCodec on FarmActivity {
  Json toJson() => {
        'id': id,
        'title': title,
        'date': date,
        'type': type,
        'note': note,
      };
}

FarmActivity activityFromJson(Json j) => FarmActivity(
      id: j['id'] as String,
      title: j['title'] as String,
      date: j['date'] as String,
      type: j['type'] as String,
      note: j['note'] as String?,
    );

extension ExpenseCodec on FarmExpense {
  Json toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'date': date,
        'amount': amount,
      };
}

FarmExpense expenseFromJson(Json j) => FarmExpense(
      id: j['id'] as String,
      title: j['title'] as String,
      category: j['category'] as String,
      date: j['date'] as String,
      amount: (j['amount'] as num).toDouble(),
    );

extension FarmCodec on Farm {
  Json toJson() => {
        'name': name,
        'region': region,
        'ward': ward,
        'goal': goal,
        'sizeHa': sizeHa,
        'monthlySales': monthlySales,
        'registered': registered,
        'crops': crops,
        'livestock': livestock,
        'tasks': [for (final item in tasks) item.toJson()],
        'activities': [for (final item in activities) item.toJson()],
        'expenses': [for (final item in expenses) item.toJson()],
      };
}

Farm farmFromJson(Json j) => Farm(
      name: j['name'] as String,
      region: j['region'] as String,
      ward: j['ward'] as String,
      goal: j['goal'] as String,
      sizeHa: (j['sizeHa'] as num).toDouble(),
      monthlySales: (j['monthlySales'] as num).toDouble(),
      registered: j['registered'] as bool,
      crops: decodeStrings(j['crops']),
      livestock: decodeStrings(j['livestock']),
      tasks: decodeList(j['tasks'], taskFromJson),
      activities: decodeList(j['activities'], activityFromJson),
      expenses: decodeList(j['expenses'], expenseFromJson),
    );

extension SaleCodec on FarmSale {
  Json toJson() => {
        'id': id,
        'item': item,
        'quantity': quantity,
        'date': date,
        'buyer': buyer,
        'amount': amount,
      };
}

FarmSale saleFromJson(Json j) => FarmSale(
      id: j['id'] as String,
      item: j['item'] as String,
      quantity: j['quantity'] as String,
      date: j['date'] as String,
      buyer: j['buyer'] as String,
      amount: (j['amount'] as num).toDouble(),
    );

extension HarvestCodec on FarmHarvest {
  Json toJson() => {
        'id': id,
        'crop': crop,
        'unit': unit,
        'date': date,
        'quantity': quantity,
      };
}

FarmHarvest harvestFromJson(Json j) => FarmHarvest(
      id: j['id'] as String,
      crop: j['crop'] as String,
      unit: j['unit'] as String,
      date: j['date'] as String,
      quantity: (j['quantity'] as num).toDouble(),
    );

extension MessageCodec on ChatMessage {
  Json toJson() => {
        'text': text,
        'time': time,
      };
}

ChatMessage messageFromJson(Json j) => ChatMessage(
      text: j['text'] as String,
      time: j['time'] as String,
    );

extension ConversationCodec on Conversation {
  Json toJson() => {
        'id': id,
        'productName': productName,
        'sellerName': sellerName,
        'sellerPhone': sellerPhone,
        'messages': [for (final item in messages) item.toJson()],
      };
}

Conversation conversationFromJson(Json j) => Conversation(
      id: j['id'] as String,
      productName: j['productName'] as String,
      sellerName: j['sellerName'] as String,
      sellerPhone: j['sellerPhone'] as String,
      messages: decodeList(j['messages'], messageFromJson),
    );

extension ReceiptCodec on AgriReceipt {
  Json toJson() => {
        'id': id,
        'receiptNumber': receiptNumber,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'productName': productName,
        'unit': unit,
        'paymentMethod': paymentMethod,
        'date': date,
        'status': status,
        'quantity': quantity,
        'unitPrice': unitPrice,
        'totalAmount': totalAmount,
      };
}

AgriReceipt receiptFromJson(Json j) => AgriReceipt(
      id: j['id'] as String,
      receiptNumber: j['receiptNumber'] as String,
      customerName: j['customerName'] as String,
      customerPhone: j['customerPhone'] as String,
      productName: j['productName'] as String,
      unit: j['unit'] as String,
      paymentMethod: j['paymentMethod'] as String,
      date: j['date'] as String,
      status: j['status'] as String,
      quantity: (j['quantity'] as num).toDouble(),
      unitPrice: (j['unitPrice'] as num).toDouble(),
      totalAmount: (j['totalAmount'] as num).toDouble(),
    );

extension PriceAlertCodec on PriceWatchAlert {
  Json toJson() => {
        'id': id,
        'cropName': cropName,
        'market': market,
        'condition': condition,
        'targetPrice': targetPrice,
        'currentPrice': currentPrice,
        'active': active,
      };
}

PriceWatchAlert priceAlertFromJson(Json j) => PriceWatchAlert(
      id: j['id'] as String,
      cropName: j['cropName'] as String,
      market: j['market'] as String,
      condition: j['condition'] as String,
      targetPrice: (j['targetPrice'] as num).toDouble(),
      currentPrice: (j['currentPrice'] as num).toDouble(),
      active: j['active'] as bool,
    );
