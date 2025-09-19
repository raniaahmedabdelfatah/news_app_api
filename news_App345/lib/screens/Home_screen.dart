import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/model/category.dart';
import 'package:news_app/widgets/article_widget/article_item.dart';
import 'package:news_app/widgets/article_widget/article_listview.dart';
import 'package:news_app/widgets/category_widget/category_item.dart';
import 'package:news_app/widgets/category_widget/category_listview.dart';

import '../manager/app_cubit.dart';
import '../manager/app_staute.dart';
import '../widgets/style.dart';
class Home_screen extends StatefulWidget {
  const Home_screen({super.key});

  @override
  State<Home_screen> createState() => _Home_screenState();
}

class _Home_screenState extends State<Home_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Center(child: Text("News App",style: TextStyle(fontSize: 30,fontWeight: FontWeight.normal,color: Colors.white),),),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
          child: category_listview(),


          ),
    SliverToBoxAdapter(
    child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
    child: BlocBuilder<app_cubit, Appstate>(
    builder: (context, state) {
    var cubit = context.read<app_cubit>();
    return Text(
    "${cubit.currentCategory} News", // ✅ بيتغير حسب الاختيار
    style: Appstyle.textstyle30.copyWith(color: Colors.black),
    );
    },
    ),
    ),
    ),


          article_listview(),
        ],
      ),
    );

  }
}
