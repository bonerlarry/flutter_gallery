import 'package:flutter/material.dart';
import 'package:my_app/app/my_icons.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final List<Map<String, dynamic>> navBarInfo;
  final Object? arguments;
  const CustomBottomNavigationBar({
    super.key,
    this.navBarInfo = const [
      {
        "title": "Buyer Orders",
        "icon": "buyer_order",
        "route": "/owner/home/buyer_orders",
      },
      {
        "title": "Late Ord.",
        "icon": "late",
        "route": "/owner/home/new_orders",
      },
      {
        "title": "Exported",
        "icon": "exported",
        "route": "/owner/home/new_orders",
      },
      {
        "title": "Supp Ord.",
        "icon": "review",
        "route": "/owner/home/new_orders",
      },
    ],
    this.arguments,
  });

  void navigateTo(BuildContext context, String myRoute) {
    if (ModalRoute.of(context)?.settings.name != myRoute) {
      // Navigator.pushNamedAndRemoveUntil(
      //   context,
      //   myRoute,
      //   (route) => route.settings.name != myRoute,
      //   arguments: arguments,
      // );
      Navigator.pushReplacementNamed(context, myRoute, arguments: arguments);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      height: 70,
      decoration: BoxDecoration(color: Color(0xfff0f0f0)),
      child: Row(
        spacing: 10,
        children: [
          ...navBarInfo.map<Widget>((item) {
            return Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    if (item["onClicked"] != null) {
                      item["onClicked"](context);
                    } else {
                      navigateTo(context, item["route"]);
                    }
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 3,
                    children: [
                      // Icon(item["icon"] ?? Icons.device_unknown_outlined),
                      MyIcons.getIcon(item["icon"] ?? "carpet"),
                      Text(
                        item["title"],
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
