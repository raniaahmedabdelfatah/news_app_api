import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_cubit.dart';
import 'package:news_app/manager/app_staute.dart';
import 'package:news_app/screens/Home_screen.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>app_cubit()..getArticle(category: "General"),
      child:  MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home_screen(),
      )

    );
  }
}
