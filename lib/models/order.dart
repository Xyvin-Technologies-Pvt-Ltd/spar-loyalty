class Order {
  final String id;
  final String orderNumber;
  final DateTime orderDate;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double discount;
  final double total;
  final OrderStatus status;
  final List<OrderItem> items;
  final String deliveryAddress;
  final String paymentMethod;
  final int pointsEarned;

  Order({
    required this.id,
    required this.orderNumber,
    required this.orderDate,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.discount,
    required this.total,
    required this.status,
    required this.items,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.pointsEarned,
  });
}

class OrderItem {
  final String productName;
  final String imageUrl;
  final int quantity;
  final double price;

  OrderItem({
    required this.productName,
    required this.imageUrl,
    required this.quantity,
    required this.price,
  });
}

enum OrderStatus {
  placed,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}
