import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late PageController _controller;
  int totalPage = 4;

  void onScroll() {
    if (kDebugMode) {
      print('test scroll');
    }
  }

@override
  void initState() {
    _controller = PageController(initialPage: 0)..addListener(onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: _controller,
      children: [
        createPage(imagePath: 'assets/images/1.jpg',
            title: 'Coffee',
            description: 'Кофе очень вкусное. Но не полезное',
            pageCount: 1),
        createPage(imagePath: 'assets/images/2.jpg',
            title: 'Шаурма',
            description: 'Шаурма вкусная. но не всегда',
            pageCount: 2),
        createPage(imagePath: 'assets/images/3.jpg',
            title: 'Пикачу',
            description: 'Пикачу желтый. Чаще всего.',
            pageCount: 3),
        createPage(imagePath: 'assets/images/4.jpg',
            title: 'Молния Маквин',
            description: 'кчау',
            pageCount: 4),
      ],
    );
  }
}


Widget createPage({required imagePath, required title, required description, required pageCount}) {
    int totalPage = 4;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        )
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            stops: const [0.3, 0.9],
            colors: [Colors.black.withOpacity(.9), Colors.black.withOpacity(0.2)],
          )
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                  pageCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '/ $totalPage',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Expanded(child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20,),
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 3),
                        child: const Icon(
                          Icons.star,
                          color: Colors.yellow,
                          size: 16,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 3),
                        child: const Icon(
                          Icons.star,
                          color: Colors.yellow,
                          size: 16,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 3),
                        child: const Icon(
                          Icons.star,
                          color: Colors.yellow,
                          size: 16,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 3),
                        child: const Icon(
                          Icons.star,
                          color: Colors.yellow,
                          size: 16,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 5),
                        child: const Icon(
                          Icons.star,
                          color: Colors.grey,
                          size: 16,
                        ),
                      ),
                      const Text('4.9', style: TextStyle(
                        color: Colors.white70),),
                      const Text('5300', style: TextStyle(
                          color: Colors.white38, fontSize: 12),),
                    ],
                  ),
                  const SizedBox(height: 20,),
                  Padding(padding: const EdgeInsets.only(right: 50),
                  child: Text(
                    description,
                    style: TextStyle(color: Colors.white.withOpacity(.7),
                    height: 1.9, fontSize: 16
                    ),
                  ),
                  ),
                  const SizedBox(height: 20,),
                  const Text('ПРОДОЛЖЕНИЕ', style: TextStyle(
                    color: Colors.white, decoration: TextDecoration.underline
                  )),
                  const SizedBox(height: 30,),
                ],
              ),
              )
            ],
          ),
        ),
      ),
    );
  }


