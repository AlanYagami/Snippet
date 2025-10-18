import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejemplo Flutter Layouts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Ejemplo Flutter Layouts'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // 👇 Variable para alternar la alineación (start, center, end)
  CrossAxisAlignment _alignment = CrossAxisAlignment.start;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- CONTADOR ---
            const Text(
              'Has presionado el botón esta cantidad de veces:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$_counter',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 32),
            const Divider(thickness: 2),
            const SizedBox(height: 16),

            // --- 1) Columna básica ---
            const Text(
              '1) Columna básica',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('A'),
                  SizedBox(height: 12),
                  Text('B'),
                  SizedBox(height: 12),
                  Text('C'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- 2) Row con espacios ---
            const Text(
              '2) Row con espacios',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.home),
                  Icon(Icons.favorite),
                  Icon(Icons.person),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- 3) Expanded & flex ---
            const Text(
              '3) Expanded & flex (proporciones)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 40,
                    color: Colors.blue,
                    alignment: Alignment.center,
                    child: const Text(
                      'flex:2',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 40,
                    color: Colors.green,
                    alignment: Alignment.center,
                    child: const Text(
                      'flex:1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // --- 4) crossAxisAlignment.stretch en Column ---
            const Text(
              '4) crossAxisAlignment.stretch en Column',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 36,
                  color: Colors.orange,
                  alignment: Alignment.center,
                  child: const Text('Ancho estirado'),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 36,
                  color: Colors.orange,
                  alignment: Alignment.center,
                  child: const Text('Ancho estirado'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // --- 5) Baseline (solo Row con textos) ---
            const Text(
              '5) Baseline (solo Row con textos)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: const [
                Text('Texto base', style: TextStyle(fontSize: 20)),
                SizedBox(width: 12),
                Text('más chico', style: TextStyle(fontSize: 14)),
                SizedBox(width: 12),
                Text('MÁS GRANDE', style: TextStyle(fontSize: 28)),
              ],
            ),

            const SizedBox(height: 24),

            // --- 6) Row con texto largo (evitar overflow) ---
            const Text(
              '6) Row con texto largo (evitar overflow)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.info),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Este es un texto largo que podría pasar el ancho de pantalla. Con Expanded evitamos el RenderFlex overflow.',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),
            const Divider(thickness: 2),

            // --- 7) Nuevo ejemplo: CrossAxisAlignment dinámico ---
            Text(
              '7) CrossAxisAlignment: ${_alignment.name.toUpperCase()}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Column(
                crossAxisAlignment: _alignment,
                children: [
                  // Row con avatar e icono
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      CircleAvatar(child: Icon(Icons.person)),
                      SizedBox(width: 12),
                      Icon(Icons.person_outline),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Nombre: Alan Benítez'),
                  const Text('Correo: alan@example.com'),
                  const Text('Teléfono: +52 777 123 4567'),
                ],
              ),
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // Alterna entre start → center → end
                  if (_alignment == CrossAxisAlignment.start) {
                    _alignment = CrossAxisAlignment.center;
                  } else if (_alignment == CrossAxisAlignment.center) {
                    _alignment = CrossAxisAlignment.end;
                  } else {
                    _alignment = CrossAxisAlignment.start;
                  }
                });
              },
              child: const Text('Cambiar alineación'),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Incrementar',
        child: const Icon(Icons.add),
      ),
    );
  }
}
