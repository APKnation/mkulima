/// Records created by the farmer on this device.
class FarmSale {
  const FarmSale({
    required this.id,
    required this.item,
    required this.quantity,
    required this.amount,
    required this.date,
    this.buyer = '',
  });

  final String id;
  final String item;
  final String quantity;
  final double amount;
  final String date;
  final String buyer;
}

class FarmHarvest {
  const FarmHarvest({
    required this.id,
    required this.crop,
    required this.quantity,
    required this.unit,
    required this.date,
  });

  final String id;
  final String crop;
  final double quantity;
  final String unit;
  final String date;
}

class ChatMessage {
  const ChatMessage({required this.text, required this.time});

  final String text;
  final String time;
}

/// Messages the farmer has written to one seller about one product.
class Conversation {
  const Conversation({
    required this.id,
    required this.productName,
    required this.sellerName,
    required this.sellerPhone,
    required this.messages,
  });

  final String id;
  final String productName;
  final String sellerName;
  final String sellerPhone;
  final List<ChatMessage> messages;
}
