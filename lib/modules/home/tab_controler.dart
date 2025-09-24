import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:on_news/models/sorces_model.dart';

import '../../modules/news/news_card.dart';
import 'cubit/home_cubit.dart';

class TabControlerWidget extends StatelessWidget {


  List<Sources>sources;
  TabControlerWidget(this.sources);
    @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: HomeCubit.get(context).sourcesList.length,
          child: TabBar(
isScrollable: true,
            onTap: (index) {
             HomeCubit.get(context).changeSources(index) ;
            },
            indicator: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(30),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.green,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            tabs:  HomeCubit.get(context).sourcesList
                .map((sources) => Tab(
                      child: Text(
                        sources.name ?? "",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
        Expanded(
          child:  ListView.builder(itemBuilder: (context, index) =>
    NewsCardItem(HomeCubit.get(context).articleList[index]),
    itemCount:HomeCubit.get(context).articleList.length ,)

        )
      ],
    );
  }
}
