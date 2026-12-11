import 'package:material_ui/material_ui.dart';

class Calculadora extends StatelessWidget {
  const Calculadora({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.menu, color: Colors.white),
            Icon(Icons.calculate, color: Colors.white),
          ],
        ),
        backgroundColor: Colors.black,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black,
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "100 / 20",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    Text(
                      "5",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 5,
                    children: [
                      Boton(
                        texto: "<--",
                        color: const Color.fromARGB(255, 134, 134, 134),
                      ),
                      Boton(
                        texto: "AC",
                        color: const Color.fromARGB(255, 134, 134, 134),
                      ),
                      Boton(
                        texto: "%",
                        color: const Color.fromARGB(255, 134, 134, 134),
                      ),
                      Boton(texto: "/", color: Colors.orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 5,
                    children: [
                      Boton(
                        texto: "7",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "8",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "9",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(texto: "X", color: Colors.orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 5,
                    children: [
                      Boton(
                        texto: "4",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "5",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "6",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(texto: "-", color: Colors.orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 5,
                    children: [
                      Boton(
                        texto: "1",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "2",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(
                        texto: "3",
                        color: const Color.fromARGB(255, 88, 88, 88),
                      ),
                      Boton(texto: "=", color: Colors.orange),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Boton extends StatelessWidget {
  final String texto;
  final Color color;

  const new({super.key, required this.texto, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      margin: EdgeInsets.only(right: 15, top: 20),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(texto, style: TextStyle(color: Colors.white, fontSize: 20)),
    );
  }
}
