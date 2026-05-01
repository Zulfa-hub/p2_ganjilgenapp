import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CekBilangan(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CekBilangan extends StatefulWidget {
  @override
  _CekBilanganState createState() => _CekBilanganState();
}

class _CekBilanganState extends State<CekBilangan> {
  final TextEditingController controller = TextEditingController();

  String hasil = '';
  Color warnaHasil = Colors.black;


  String mode = 'Ganjil Genap';
  List<String> deret = [];

  String cekGanjilGenap(int angka) {
    if (angka % 2 == 0) {
      return 'Genap';
    } else {
      return 'Ganjil';
    }
  }

  String fizzBuzz(int n) {
    if (n % 3 == 0 && n % 5 == 0) {
      return 'FizzBuzz';
    } else if (n % 3 == 0) {
      return 'Fizz';
    } else if (n % 5 == 0) {
      return 'Buzz';
    } else {
      return n.toString();
    }
  }

  void proses() {
    setState(() {
      if (controller.text.isEmpty) {
        hasil = 'Input tidak boleh kosong';
        warnaHasil = Colors.red;
      } else {
        int? angka = int.tryParse(controller.text);

        if (angka == null) {
          hasil = 'Masukkan angka yang valid';
          warnaHasil = Colors.red;
        } else {

          if (mode == 'Ganjil Genap') {
            hasil = cekGanjilGenap(angka);
          }

          else {
            hasil = fizzBuzz(angka);
          }

          warnaHasil = Colors.green;
        }
      }
    });
  }

  void buatDeretFizzBuzz() {
    deret.clear();

    for (int i = 1; i <= 20; i++) {
      deret.add(fizzBuzz(i));
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ganjil Genap & FizzBuzz'),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [

            DropdownButton<String>(
              value: mode,
              items: [
                DropdownMenuItem(
                  value: 'Ganjil Genap',
                  child: Text('Ganjil Genap'),
                ),
                DropdownMenuItem(
                  value: 'FizzBuzz',
                  child: Text('FizzBuzz'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  mode = value!;
                });
              },
            ),

            SizedBox(height: 20),

            // INPUT
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan angka',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: proses,
              child: Text('Cek'),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: buatDeretFizzBuzz,
              child: Text('Tampilkan Deret FizzBuzz'),
            ),

            SizedBox(height: 20),

            Text(
              hasil,
              style: TextStyle(
                fontSize: 24,
                color: warnaHasil,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.separated(
                itemCount: deret.length,

                separatorBuilder: (context, index) {
                  return Divider();
                },

                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      'Angka ${index + 1} : ${deret[index]}',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}