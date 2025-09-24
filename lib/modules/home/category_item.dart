import 'package:flutter/material.dart';

import '../../models/category_model.dart';

class CategoryItem extends StatelessWidget {
  CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: categoryModel.color,
          borderRadius: BorderRadius.only(topRight: Radius.circular(20))),
      child: Column(
        children: [
          Expanded(child: Image.asset(categoryModel.image)),
          Text(categoryModel.name,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400,
              color: Colors.white)),
        ],
      ),
    );
  }

  CategoryItem(this.categoryModel);
}
