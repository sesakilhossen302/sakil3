import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: porject3Class()),
    );
  }
}

class porject3Class extends StatelessWidget {
  const porject3Class({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> transactions = [
      {
        "name": "Alamin Sarkar",
        "date": "05 Jan 2024",
        "amount": "+\$200.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Rubel Hasan ",
        "date": "04 Feb 2024",
        "amount": "+\$300.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.red,
      },
      {
        "name": "Spotify",
        "date": "04 Feb 2024",
        "amount": "-\$300.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Raju Ahmed",
        "date": "06 Apr 2024",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Rubel Hasan ",
        "date": "04 Feb 2024",
        "amount": "+\$300.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.red,
      },
      {
        "name": "Najmul Huda",
        "date": "06 Apr 2024",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Sakil Hossen",
        "date": "8 Sep, 2020",
        "amount": "+\$50000.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Ronald ",
        "date": "04 Feb 2024",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.red,
      },
      {
        "name": "Jacob",
        "date": "17 Oct, 2020",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Mitchell",
        "date": "22 Oct, 2020",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Jane Cooper ",
        "date": "22 Oct, 2020",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.red,
      },
      {
        "name": "Rinty Moni",
        "date": "06 Apr 2024",
        "amount": "+\$500.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
      {
        "name": "Belal",
        "date": "26 jan 2025",
        "amount": "+\$5000.00",
        "image": "assets/images/alamin.png",
        "amountColor": Colors.green,
      },
    ];

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_back, size: 18, color: Colors.black),
          ),
          title: const Center(
            child: Text(
              "History",
              style: TextStyle(fontSize: 16, color: Color(0xff000000)),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none,
                size: 18,
                color: Colors.black,
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Container(
                height: 35,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xffFFFFFF),
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black54.withOpacity(0.15),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const TabBar(
                  indicator: BoxDecoration(
                    color: Color(0xFF001F4D),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  tabs: [
                    TabItem(title: "All", count: 0),
                    TabItem(title: "Send", count: 0),
                    TabItem(title: "Request", count: 0),
                    TabItem(title: "Transfer", count: 0),
                  ],
                ),
              ),
            ),
          ),
        ),

        body: Container(
          color: const Color(0xffFFFFFF),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Recently Transaction",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text("See all", style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),

              // ListView.builder
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final t = transactions[index];
                    return TransactionTile(
                      name: t['name'],
                      date: t['date'],
                      amount: t['amount'],
                      imagePath: t['image'],
                      amountColor: t['amountColor'],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFF001F4D),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          showUnselectedLabels: true,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home_outlined,
                size: 18,
                color: Color(0xffE4E4E4),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.credit_card_outlined,
                size: 18,
                color: Color(0xffE4E4E4),
              ),
              label: "My Cards",
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.history_edu_outlined,
                size: 18,
                color: Color(0xffE4E4E4),
              ),
              label: "History",
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person_2_outlined,
                size: 18,
                color: Color(0xffE4E4E4),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}

//  TransactionTile Widget
class TransactionTile extends StatelessWidget {
  final String name;
  final String date;
  final String amount;
  final String imagePath;
  final Color amountColor;

  const TransactionTile({
    super.key,
    required this.name,
    required this.date,
    required this.amount,
    required this.imagePath,
    this.amountColor = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 4,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 16, backgroundImage: AssetImage(imagePath)),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    date,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}

// TabItem Widget
class TabItem extends StatelessWidget {
  final String title;
  final int count;

  const TabItem({super.key, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, overflow: TextOverflow.ellipsis),
          count > 0
              ? Container(
            margin: const EdgeInsetsDirectional.only(start: 5),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                count > 9 ? "9+" : count.toString(),
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ),
          )
              : const SizedBox(),
        ],
      ),
    );
  }
}
