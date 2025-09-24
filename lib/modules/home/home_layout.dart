import 'package:flutter/material.dart';
import 'package:on_news/models/category_model.dart';

import 'category_tap.dart';
import 'drawer_tap.dart';
import '../news/news_tab.dart';
class LayOut extends StatefulWidget {
  static const String routname = "LayOut";

  @override
  State<LayOut> createState() => _LayOutState();
}

class _LayOutState extends State<LayOut> {
  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categories = CategoryModel.getCategories();

    return Scaffold(
      drawer: DrawerTap(onDrawerClick),
      appBar: AppBar(
        title: Text(
          "On News",
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: Colors.white),
        ),
      ),
      body:
      Stack(children: [
        Container(
          child: Image.asset(
            "assets/images/bg.png",
            fit: BoxFit.fill,
            width: double.infinity,
          ),
        ),
        categoryModel==null ?
        CategoryTap(categories, onCategoryClick)
            : NewsTab(categoryModel!.id),

      ]),
    );
  }
  CategoryModel? categoryModel =null;

  onCategoryClick(category){
    categoryModel=category;
    setState(() {

    });
  }
  onDrawerClick(){
    categoryModel =null;
    setState(() {
      Navigator.pop(context);
    });
  }
}
