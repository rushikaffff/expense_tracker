class Expense {
  String title;
  double amount;
  String category;

  Expense({
    required this.title,
    required this.amount,
    required this.category,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      title: json['title'],
      amount: json['amount'],
      category: json['category'],
    );
  }
}