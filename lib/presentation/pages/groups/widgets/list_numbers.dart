import 'package:flutter/material.dart';

class ListNumbers extends StatefulWidget {
  const ListNumbers({super.key, required this.onSelected});

  final ValueChanged<int> onSelected;

  @override
  State<ListNumbers> createState() => _ListNumbersState();
}

class _ListNumbersState extends State<ListNumbers> {
  final _minutes = [1, 2, 4, 5, 10, 20, 30, 60];
  int? _selectedMinute;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.only(top: 5, bottom: 5),
      child: ListView.builder(
        itemCount: _minutes.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              widget.onSelected(_minutes[index]);
              setState(() {
                _selectedMinute = _minutes[index];
              });
            },
            child: Container(
              height: 50,
              width: 50,
              margin: EdgeInsets.symmetric(horizontal: 5),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_selectedMinute == _minutes[index])
                    Icon(Icons.check_circle, color: Colors.white, size: 14),

                  Center(
                    child: Text(
                      '${_minutes[index]}',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
