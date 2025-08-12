import 'package:flutter/material.dart';

class TabBarViewWidget extends StatelessWidget {
  final TabController tabController;
  const TabBarViewWidget({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: [
        Container(
          height: 250,
          color: Colors.blue[50],
          child: Center(child: Text('Tab 1 Content, height 250')),
        ),
        Container(
          height: 350,
          color: Colors.red[50],
          child: Center(child: Text('Tab 2 Content: height 350')),
        ),
        Container(
          height: 120,
          color: Colors.orange[50],
          child: Center(child: Text('Tab 3 Content, height 120')),
        ),
      ],
    );
  }
}
