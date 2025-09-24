import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:on_news/modules/home/cubit/home_cubit.dart';
import '../home/tab_controler.dart';

class NewsTab extends StatelessWidget {
  String catId;

  NewsTab(this.catId);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..grtSources(catId),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is HomeGetSourcesLodingState ||
              state is HomeGetNewsLodingState) {
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => AlertDialog(

                backgroundColor: Colors.transparent,
                title: CircularProgressIndicator(),
                elevation: 0,
              ),
            );
          } else if (state is HomeGetSourcesSuccessState ||
              state is HomeChangeSourceState) {
            HomeCubit.get(context).getNewsData();
          }
         else if (state is HomeGetNewsSuccessState) {
          Navigator.pop(context);
          }
        },
        builder: (context, state) {
          if (state is HomeGetSourcesLodingState) {
            return Center(child: CircularProgressIndicator());
          } else
            return TabControlerWidget(HomeCubit.get(context).sourcesList);
        },
      ),
    );
  }
}
