/// Immutable review for a seller on a specific order.
class Review {
  final String id;
  final String orderId;
  final String sellerHandle;
  final String sellerName;
  final String reviewerName;
  final int rating; // 1..5
  final String comment; // may be empty
  final DateTime createdAt;

  const Review({
    required this.id,
    required this.orderId,
    required this.sellerHandle,
    required this.sellerName,
    required this.reviewerName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Review copyWith({
    String? id,
    String? orderId,
    String? sellerHandle,
    String? sellerName,
    String? reviewerName,
    int? rating,
    String? comment,
    DateTime? createdAt,
  }) {
    return Review(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      sellerHandle: sellerHandle ?? this.sellerHandle,
      sellerName: sellerName ?? this.sellerName,
      reviewerName: reviewerName ?? this.reviewerName,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'orderId': orderId,
    'sellerHandle': sellerHandle,
    'sellerName': sellerName,
    'reviewerName': reviewerName,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Review.fromMap(Map<String, dynamic> map) => Review(
    id: map['id'] as String,
    orderId: map['orderId'] as String,
    sellerHandle: map['sellerHandle'] as String,
    sellerName: map['sellerName'] as String,
    reviewerName: map['reviewerName'] as String,
    rating: map['rating'] as int,
    comment: map['comment'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );
}