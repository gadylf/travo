import 'package:flutter/material.dart';
import 'package:travo/utils/app_color.dart';
import 'package:travo/utils/theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          leading: Container(
            margin: const EdgeInsets.only(left: 10),
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withValues(alpha: 0.3),
            ),
            child: Center(
              child: IconButton(
                icon: Icon(Icons.arrow_back_ios),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40)),
          ),
          backgroundColor: kPrimaryColor,
          expandedHeight: 200.0,
          flexibleSpace: FlexibleSpaceBar(
            title: Text("Login", style: Theme.of(context).textTheme.title),
            background: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(0),
                child: Text("Join us", style: Theme.of(context).textTheme.body),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
