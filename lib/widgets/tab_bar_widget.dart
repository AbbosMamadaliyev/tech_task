import 'package:flutter/material.dart';

class TabBarWidget extends StatelessWidget {
  final TabController tabController;
  const TabBarWidget({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      tabs: [
        Tab(text: 'Tab 1', icon: Icon(Icons.home)),
        Tab(text: 'Tab 2', icon: Icon(Icons.search)),
        Tab(text: 'Tab 3', icon: Icon(Icons.settings)),
      ],
    );
  }
}
