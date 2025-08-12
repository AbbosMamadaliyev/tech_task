import 'package:flutter/material.dart';
import 'package:tech_task/widgets/list_item.dart';
import 'package:tech_task/widgets/tab_bar_widget.dart';
import 'package:tech_task/widgets/tabbar_view_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController tabController;
  double height = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this)
      ..addListener(() {
        if (tabController.index == 0) {
          height = 250;
        } else if (tabController.index == 1) {
          height = 350;
        } else if (tabController.index == 2) {
          height = 120;
        }
        setState(() {});
      });
  }

  @override
  dispose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page'), centerTitle: true),
      body: ListView(
        children: [
          ListItem(random: 100),
          TabBarWidget(tabController: tabController),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: height, maxHeight: height),
            child: TabBarViewWidget(tabController: tabController),
          ),
          ListItem(random: 200),
          ListItem(random: 140),
          ListItem(random: 120),
          ListItem(random: 40),
          ListItem(random: 240),
          ListItem(random: 230),
          ListItem(random: 20),
          ListItem(random: 240),
          ListItem(random: 0),
          ListItem(random: 250),
        ],
      ),
    );
  }
}
