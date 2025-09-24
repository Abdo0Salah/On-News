import 'dart:ui';

import 'package:flutter/material.dart';

class CategoryModel {
  String name;
  String id;
  String image;
  Color color;

  CategoryModel(this.name, this.id, this.image, this.color);
  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
          "Business", "business", "assets/images/business.png", Colors.green),
      CategoryModel("Entertainment", "entertainment",
          "assets/images/entertainment.png", Colors.red),
      CategoryModel(
          "General", "general", "assets/images/general.png", Colors.blue),
      CategoryModel(
          "Health", "health", "assets/images/health.png", Colors.yellow),
      CategoryModel(
          "Science", "science", "assets/images/science.png", Colors.teal),
      CategoryModel(
          "Sports", "sports", "assets/images/sport.png", Colors.deepOrangeAccent),
      CategoryModel("Technology", "technology", "assets/images/business.png",
          Colors.pinkAccent),
    ];
  }
}
