import 'package:flutter/material.dart';

import '../../models/category_model.dart';
import 'category_item.dart';

class CategoryTap extends StatelessWidget {
   CategoryTap(this.cateegory,this.onClick);
  List <CategoryModel>cateegory;
  Function onClick;
  @override
  Widget build(BuildContext context) {
    return  Column(children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Pick your categoryof interest",
        style: TextStyle(fontWeight: FontWeight.w700,
        fontSize: 22),
        ),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView(

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
              mainAxisSpacing: 12,
               crossAxisSpacing: 18),
            children: cateegory.map((cat) => InkWell(
                child: CategoryItem(cat),
            onTap: () {
              onClick(cat);
            },
            )).toList(),

          ),
        ),
      )
    ],);
  }
}
