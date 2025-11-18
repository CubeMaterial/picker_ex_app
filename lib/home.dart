import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late String _dan;
  late List<int> _gugudanList;
  late int _selectedIndex;
  @override
  void initState() {
    super.initState();

    _gugudanList = List.generate(8, (index) => index + 2);
    _selectedIndex = 3;
    _dan = '${_gugudanList[_selectedIndex]}DAN';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_dan),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '단 선택',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(
              width: 300,
              height: 250,
              child: Center(
                child: CupertinoPicker(
                  itemExtent: 50,
                  scrollController: FixedExtentScrollController(
                    initialItem: _selectedIndex,
                  ),
                  onSelectedItemChanged: (value) {
                    _selectedIndex = value;
                    _dan = '${_gugudanList[_selectedIndex]}단';
                    setState(() {});
                  },
                  children: List.generate(_gugudanList.length, (index) {
                    return Text('${_gugudanList[index]}단');
                  }),
                ),
              ),
            ),
            Container(
              width: 300,
              height: 350,
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(9, (index) {
                  return returnShowingText(_gugudanList[_selectedIndex], (index+1));
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Text returnShowingText(int dan, int index) {
    return Text(
      '$dan X $index = ${dan * index}',
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
