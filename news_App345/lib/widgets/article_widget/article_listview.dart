import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_cubit.dart';
import 'package:news_app/manager/app_staute.dart';
import 'package:news_app/model/Article.dart';
import 'package:news_app/widgets/article_widget/article_item.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class article_listview extends StatelessWidget {
  const article_listview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<app_cubit, Appstate>(
      builder: (context, state) {
        if (state is sucessstate) {
          return SliverList.builder(
            itemBuilder: (context, index) {
              return article_item(article: state.articles[index]);
            },
            itemCount: state.articles.length,
          );
        } else if (state is errorstate) {
          return SliverToBoxAdapter(child: Text("Error: ${state.message}"));
        } else {
          return SliverList.builder(
            itemCount: 5, // عدد العناصر الوهمية (placeholders)
            itemBuilder: (context, index) {
              return Shimmer(
                duration: const Duration(seconds: 5),
                interval: const Duration(seconds: 2),
                color: Colors.grey[300]!, // لون مناسب للـ Shimmer
                colorOpacity: 0.3,
                enabled: true,
                direction: ShimmerDirection.fromLTRB(),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  height: 100, // ارتفاع الـ placeholder
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            },
          );
        }
      },
    );
  }
}