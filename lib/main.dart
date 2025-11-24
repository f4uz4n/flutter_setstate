// Import library Flutter Material Design untuk UI components
import 'package:flutter/material.dart';

// Fungsi main sebagai entry point aplikasi, menjalankan MyApp widget
void main() => runApp(const MyApp());

// Class MyApp yang extends StatelessWidget (widget yang tidak memiliki state)
class MyApp extends StatelessWidget {
  // Constructor dengan parameter super.key untuk optimasi Flutter
  const MyApp({super.key});

  // Override method build untuk membangun UI widget
  @override
  Widget build(BuildContext context) {
    // Return MaterialApp sebagai root widget dengan home CounterPage
    return MaterialApp(home: CounterPage());
  }
}

// Class CounterPage yang extends StatefulWidget (widget yang memiliki state)
class CounterPage extends StatefulWidget {
  // Override method createState untuk membuat instance dari state class
  @override
  _CounterPageState createState() => _CounterPageState();
}

// Class _CounterPageState yang extends State<CounterPage> untuk mengelola state
class _CounterPageState extends State<CounterPage> {
  // Deklarasi variabel counter dengan tipe int dan nilai awal 0
  int counter = 0;

  // Method increment untuk menambah nilai counter
  void increment() {
    // Memanggil setState untuk memberitahu Flutter bahwa state berubah
    setState(() {
      // Increment nilai counter sebanyak 1
      counter++;
    });
  }

  // Override method build untuk membangun UI dari CounterPage
  @override
  Widget build(BuildContext context) {
    // Return Scaffold sebagai struktur dasar Material Design
    return Scaffold(
      // AppBar sebagai header aplikasi dengan title
      appBar: AppBar(title: Text("Counter (setState)")),
      // Body berisi widget Center untuk menempatkan konten di tengah
      body: Center(child: Text("$counter", style: TextStyle(fontSize: 40))),
      // FloatingActionButton sebagai tombol aksi mengambang
      floatingActionButton: FloatingActionButton(
        // onPressed akan memanggil method increment saat tombol ditekan
        onPressed: increment,
        // child berisi Icon dengan icon add (tanda plus)
        child: Icon(Icons.add),
      ),
    );
  }
}
