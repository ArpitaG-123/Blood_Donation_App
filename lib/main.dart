import 'package:flutter/material.dart';

void main() {
  runApp(BloodDonationApp());
}

class BloodDonationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DonorFormPage(),
    );
  }
}

class DonorFormPage extends StatefulWidget {
  @override
  _DonorFormPageState createState() => _DonorFormPageState();
}

class _DonorFormPageState extends State<DonorFormPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  String bloodGroup = "A+";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Blood Donation App"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Age",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Enter Phone Number",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Select Blood Group",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            RadioListTile(
              title: Text("A+"),
              value: "A+",
              groupValue: bloodGroup,
              onChanged: (value) {
                setState(() {
                  bloodGroup = value!;
                });
              },
            ),

            RadioListTile(
              title: Text("B+"),
              value: "B+",
              groupValue: bloodGroup,
              onChanged: (value) {
                setState(() {
                  bloodGroup = value!;
                });
              },
            ),

            RadioListTile(
              title: Text("O+"),
              value: "O+",
              groupValue: bloodGroup,
              onChanged: (value) {
                setState(() {
                  bloodGroup = value!;
                });
              },
            ),
            RadioListTile(
              title: Text("AB+"),
              value: "AB+",
              groupValue: bloodGroup,
              onChanged: (value) {
                setState(() {
                  bloodGroup = value!;
                });
              },
            ),
            RadioListTile(
              title: Text("O-"),
              value: "O-",
              groupValue: bloodGroup,
              onChanged: (value) {
                setState(() {
                  bloodGroup = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),

              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) => ResultPage(
                      name: nameController.text,
                      age: ageController.text,
                      phone: phoneController.text,
                      bloodGroup: bloodGroup,
                    ),
                  ),
                );
              },

              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {

  final String name;
  final String age;
  final String phone;
  final String bloodGroup;

  ResultPage({
    required this.name,
    required this.age,
    required this.phone,
    required this.bloodGroup,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Donor Card"),
        backgroundColor: Colors.red,
      ),

      body: Center(
        child: Card(
          elevation: 10,
          margin: EdgeInsets.all(20),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 80,
                ),

                SizedBox(height: 20),

                Text(
                  "Donor Registered Successfully",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Name: $name",
                  style: TextStyle(fontSize: 18),
                ),

                Text(
                  "Age: $age",
                  style: TextStyle(fontSize: 18),
                ),

                Text(
                  "Phone: $phone",
                  style: TextStyle(fontSize: 18),
                ),

                Text(
                  "Blood Group: $bloodGroup",
                  style: TextStyle(fontSize: 18),
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: Text("Back"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}