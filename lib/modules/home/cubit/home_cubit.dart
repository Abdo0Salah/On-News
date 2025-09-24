import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../../models/news_response.dart';
import '../../../models/sorces_model.dart';
import '../../../shared/component/constants.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitState());

  static HomeCubit get(context) => BlocProvider.of(context);
  List<Sources> sourcesList=[];
  List<Articles>articleList =[];
  int selectedIndex = 0 ;
void changeSources (int value){
  emit(HomeInitState());
  selectedIndex =value;
  emit(HomeChangeSourceState());
}

  Future<void> grtSources(String catId) async {
    emit(HomeGetSourcesLodingState());
    Uri url = Uri.https(baseUrl, "/v2/top-headlines/sources",
        {"apiKey": apiKey, "category": catId});
    http.Response response = await http.get(url);
    try {
      var jsonData = jsonDecode(response.body);
      SorcesModel SorceResponse = SorcesModel.fromJson(jsonData);
      sourcesList= SorceResponse.sources ?? [];
      emit(HomeGetSourcesSuccessState());
    } catch (e) {
      emit(HomeGetSourcesErrorState());
      throw e;
    }
  }



  Future<void> getNewsData() async {
    emit(HomeGetNewsLodingState());
    Uri uri = Uri.https(
        baseUrl, "/v2/everything", {"apiKey": apiKey, "sources": "${sourcesList[selectedIndex].id}"});
    print(sourcesList[selectedIndex].id);
    http.Response response = await http.get(uri);
    try {
      var jsonData = jsonDecode(response.body);
      NewsResponse newsResponse = NewsResponse.fromJson(jsonData);
      articleList= newsResponse.articles??[];
      emit(HomeGetNewsSuccessState());

    }
    catch(e){
      emit(HomeGetNewsErrorState());
      throw e ;
    }
  }
}
