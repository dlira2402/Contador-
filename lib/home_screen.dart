import 'package:flutter/material.dart';
import 'info_screen.dart';

class Home_screen extends StatefulWidget {
  const Home_screen({super.key});

  @override
  State<Home_screen> createState() => _Home_screenState();
}

class _Home_screenState extends State<Home_screen> {
  num number = 0; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              const ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage('assets/fotico.png')),
                title: Text('Daniel Lira'),
              ),
              const Divider(),
              ListTile(
                title: const Text('Info'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const InfoScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        centerTitle: true,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Suma
                IconButton.filled(
                  onPressed: () {
                    setState(() {
                      number += 1;
                    });
                  },
                  icon: const Icon(Icons.add),
                  iconSize: 36,
                ),
                const SizedBox(height: 24),

                // Mini validacion para que no se pueda dividir entre 0 y asi
                AnimatedNumber(value: number),

                const SizedBox(height: 24),

                // Resta
                IconButton.filled(
                  onPressed: () {
                    setState(() {
                      number -= 1;
                    });
                  },
                  icon: const Icon(Icons.remove),
                  iconSize: 36,
                ),
                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Multiplicacion
                    IconButton(
                      onPressed: () {
                        setState(() {
                          number *= 2;
                        });
                      },
                      icon: const Text(
                        '×2',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: IconButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(18),
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.18),
                      ),
                    ),

                    // Division
                    IconButton(
                      onPressed: () {
                        setState(() {
                          number /= 2;
                        });
                      },
                      icon: const Text(
                        '÷2',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: IconButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(18),
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.18),
                      ),
                    ),

                    // Reseteo
                    IconButton(
                      onPressed: () {
                        setState(() {
                          number = 0;
                        });
                      },
                      icon: const Icon(Icons.restart_alt, color: Colors.white),
                      iconSize: 26,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.14),
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// separe esta logica en otro widget, me permite hacer filtro entre operaciones que no se pueden y ademas le añadi una pequeña animacion
class AnimatedNumber extends StatelessWidget {
  final num value;
  const AnimatedNumber({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    String displayNumber;
    if (value % 1 == 0) {
      displayNumber = value.toInt().toString();
    } else {
      displayNumber = value.toStringAsFixed(2);
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
      child: Text(
        displayNumber,
        key: ValueKey(displayNumber),
        style: const TextStyle(
          fontSize: 84,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
