import 'package:flutter/material.dart';
import 'package:untitled4/home/model/category1.dart';
import 'package:untitled4/home/widget/home_grid_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home';
  final List<Category1> categoriesList = [];

  HomeScreen({super.key}) {
    createCategory();
  }

  void createCategory() {
    for (int i = 0; i < 1000; i++) {
      categoriesList.add(
        Category1(text: 'Car num $i', image: 'assets/images/img.png'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.purple,
        toolbarHeight: 80,
        title: const Text(
          'Home Screen',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: 25,
          ),
        ),
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عدد الأعمدة
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
        ),
        itemCount: categoriesList.length, // << مهم جداً
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          return HomeGridWidget(
            image: categoriesList[index].image,
            textImage: categoriesList[index].text,
            item: categoriesList[index],
          );
        },
      ),
    );
  }
}
