import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController celsiusController = TextEditingController();
  TextEditingController fahrenheitController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff003366),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 80, left: 10, right: 10, bottom: 10),
          child: Column(
            children: [
              Text(
                'Conversor de Temperatura',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffFFC801),
                ),
              ),
              Text(
                'Converta de Celsius para Fahrenheit ',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: celsiusController,
                onTap: () {
                  celsiusController.clear();
                },
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    double celsius = double.tryParse(value) ?? 0.0;
                    double fahrenheit = (celsius * 9 / 5) + 32;
                    fahrenheitController.text = fahrenheit.toStringAsFixed(2);
                  });
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: 'Digite a temperatura em Celsius',
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 22, 16, 16),
                  ),
                ),
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20),
              TextField(
                controller: fahrenheitController,
                keyboardType: TextInputType.number,
                readOnly: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: 'Digite a temperatura em Fahrenheit',
                  labelStyle: TextStyle(color: Colors.black),
                ),
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      celsiusController.clear();
                      fahrenheitController.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text('Limpar', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
