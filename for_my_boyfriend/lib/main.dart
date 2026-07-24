import 'package:flutter/material.dart';
import 'package:for_my_boyfriend/pages/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MyBoyfriendApp());
  }
}

class MyBoyfriendApp extends StatelessWidget {
  const MyBoyfriendApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 163, 192),
      appBar: AppBar(
        toolbarHeight: 25,
        backgroundColor: const Color.fromARGB(255, 247, 163, 192),
        title: const Text(
          'For My Boyfriend <3',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color.fromRGBO(255, 195, 215, 1),
            fontFamily: 'serif',
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.75,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 233, 241),
            border: Border.all(
              color: const Color.fromARGB(255, 255, 251, 251),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(50),
            // image: const DecorationImage(
            //   image: AssetImage('assets/images/fondo-container-main.jpg'),
            //   fit: BoxFit.cover,
            // ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const HeartAnimation(),
              const SizedBox(height: 10),
              const Text(
                '¡Te Quiero un montón!',
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'serif',
                  color: Color.fromARGB(255, 214, 29, 91),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Si estás leyendo esto, significa que... La terminé!!.\n\nSin querer terminé creando una App solo para ti. <3\nQuería regalarte algo diferente. No algo que con el tiempo se olvidara, sino algo que pudieras abrir cualquier día y sentirte un poquito más cerca de mí, recordando lo muchísimo que te quiero. Esta app es mi manera de decirte, una y otra vez, lo importante que eres para mí y lo feliz que me hace tenerte en mi vida.\n\nCada palabra, cada detalle y cada línea de código fueron diseñados pensando en ti. Detrás de todo esto hay horas de trabajo, porque detrás de cada línea de código hay un Te Quiero que no siempre sé decir con palabras., Porque, cuando se trata de ti, nunca siento que sea suficiente; siempre quiero darte un poco más de mí, porque te lo mereces.\n\nQuiero que este sea un lugar al que puedas volver cuando me extrañes, cuando necesites sonreír o simplemente cuando quieras recordar que hay una mujer que se siente inmensamente orgullosa del hombre que eres.\n\nGracias por existir, por hacerme sentir tan feliz.\nDisfrútala. Está hecha con todo mi amor, exclusivamente para mi pedazito de cielo.',
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'serif',
                  color: Color.fromARGB(255, 214, 29, 91),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith<Color>((
                    states,
                  ) {
                    if (states.contains(WidgetState.pressed)) {
                      return const Color.fromARGB(255, 248, 121, 174);
                    }
                    return const Color.fromARGB(255, 233, 64, 120);
                  }),
                ),
                child: const Text(
                  'Iniciar',
                  style: TextStyle(
                    fontFamily: 'serif',
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeartAnimation extends StatefulWidget {
  const HeartAnimation({super.key});

  @override
  State<HeartAnimation> createState() => _HeartAnimationState();
}

class _HeartAnimationState extends State<HeartAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Icon(
        Icons.favorite,
        color: Colors.pinkAccent,
        size: 100,
      ),
    );
  }
}
