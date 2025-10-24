import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool Status = false;
  bool Status1 = false;
  bool Status2 = false;
  bool Status3 = false;
  bool Status4 = false;
  bool Status5 = false;
  bool Status6 = false;
  bool Switchvalue = false;
  int Radiovalue = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(500),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          "Grouped Button Exampled",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Basic CheckboxGroup",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow(
                  value: Status,
                  day: "Sunday",
                  onchanged: (value) {
                    Status = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status1,
                  day: "Monday",
                  onchanged: (value) {
                    Status1 = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status2,
                  day: "Tuesday",
                  onchanged: (value) {
                    Status2 = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status3,
                  day: "Wednesday",
                  onchanged: (value) {
                    Status3 = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status4,
                  day: "Thursday",
                  onchanged: (value) {
                    Status4 = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status5,
                  day: "Friday",
                  onchanged: (value) {
                    Status5 = value;
                    setState(() {});
                  },
                ),
                _buildRow(
                  value: Status6,
                  day: "Saturday",
                  onchanged: (value) {
                    Status6 = value;
                    setState(() {});
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "Basic RadioButtonGroup",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),

            RadioMenuButton(
              style: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(Colors.green),
              ),
              value: 1,
              groupValue: Radiovalue,
              onChanged: (value) {
                Radiovalue = value!;
                setState(() {});
              },
              child: Text(
                "Option 1",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            RadioMenuButton(
              value: 2,
              groupValue: Radiovalue,
              onChanged: (value) {
                Radiovalue = value!;
                setState(() {});
              },
              child: Text(
                "Option 2",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.only(left: 40),
              height: 60,
              width: MediaQuery.sizeOf(context).width,
              color: Colors.white,
              child: Row(
                spacing: 5,
                children: [
                  Icon(Icons.lightbulb_outline, size: 28),
                  Text(
                    "Light",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  Spacer(),
                  Switch(
                    activeColor: Colors.blue,
                    value: Switchvalue,
                    onChanged: (value) {
                      Switchvalue = value;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Center(
              child: Switchvalue == true
                  ? Icon(
                      shadows: [Shadow(color: Colors.amber, blurRadius: 140)],
                      Icons.lightbulb,
                      size: 60,
                      color: Colors.amber,
                    )
                  : Icon(Icons.lightbulb, size: 60, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Row _buildRow({String? day, ValueChanged? onchanged, bool? value}) {
    return Row(
      children: [
        Checkbox(activeColor: Colors.blue, value: value, onChanged: onchanged),
        Text(
          "$day",
          style: TextStyle(
            color: Colors.black,
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
