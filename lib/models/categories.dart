import 'package:flutter/material.dart';

class CategoryInfo {
  final String name;
  final IconData icon;
  final Color color;
  const CategoryInfo(this.name, this.icon, this.color);
}

const expenseCategories = [
  CategoryInfo('Food', Icons.restaurant, Color(0xFFFF7043)),
  CategoryInfo('Transport', Icons.directions_bus, Color(0xFF42A5F5)),
  CategoryInfo('Shopping', Icons.shopping_bag, Color(0xFFAB47BC)),
  CategoryInfo('Bills', Icons.receipt_long, Color(0xFFEF5350)),
  CategoryInfo('Health', Icons.favorite, Color(0xFF26A69A)),
  CategoryInfo('Other', Icons.category, Color(0xFF78909C)),
];

const incomeCategories = [
  CategoryInfo('Salary', Icons.work, Color(0xFF66BB6A)),
  CategoryInfo('Freelance', Icons.laptop, Color(0xFF29B6F6)),
  CategoryInfo('Gift', Icons.card_giftcard, Color(0xFFFFCA28)),
  CategoryInfo('Other', Icons.category, Color(0xFF78909C)),
];

CategoryInfo findCategory(String name) {
  return [...expenseCategories, ...incomeCategories]
      .firstWhere((c) => c.name == name, orElse: () => expenseCategories.last);
}