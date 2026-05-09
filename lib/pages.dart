import 'package:flutter/material.dart';
import 'package:login_page/contents.dart';
import 'package:login_page/home_page.dart';
import 'package:login_page/page_content_widget.dart';
import 'package:login_page/services/preferences_service.dart';

class Pages extends StatefulWidget {
  const Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  final PageController _pageController = PageController();

  int selectedPageIndex = 0;

  final List _pages = [
    const Contents(
      imgUrl: 'assets/images/img1.png',
      title: 'first Title',
      subTitle: 'switch between these pages',
    ),
    const Contents(
      imgUrl: 'assets/images/img2.png',
      title: 'Go On',
      subTitle: 'You will see a lot',
    ),
    const Contents(
      imgUrl: 'assets/images/img6.png',
      title: 'Don\'t Worry',
      subTitle: 'Funny time and intersting things',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> next() async {
    if (selectedPageIndex < _pages.length - 1) {
      ++selectedPageIndex;
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      await PreferencesService.instance.setBool('show_start_pages_done', true);
      if(mounted){
        Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50),
      child: Column(
        spacing: 20,
        children: [
          Flexible(
            child: PageView.builder(
              itemCount: _pages.length,
              controller: _pageController,
              onPageChanged: (value) {
                setState(() {
                  selectedPageIndex = value;
                });
              },
              itemBuilder: (_, index) {
                return PageContentWidget(content: _pages[index]);
              },
              // children: List.generate(
              //   _pages.length,
              //   (index) => PageContentWidget(content: _pages[index]),
              // ),
            ),
          ),
          Row(
            mainAxisAlignment: .center,
            spacing: 10,
            children: List.generate(_pages.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: selectedPageIndex == index ? 18 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: selectedPageIndex == index
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outline,
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }),
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                textStyle: const TextStyle(fontWeight: .bold, fontSize: 16),
              ),
              onPressed: next,
              child: Text(
                selectedPageIndex == _pages.length - 1 ? 'Get Started' : 'Next',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
