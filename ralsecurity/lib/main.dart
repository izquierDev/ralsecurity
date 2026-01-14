import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const RalFuturisticApp());
}

class RalFuturisticApp extends StatelessWidget {
  const RalFuturisticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RAL SECURITY | NEXT GEN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF050511),
        primaryColor: const Color(0xFFB31B2C),
        textTheme: GoogleFonts.exo2TextTheme(Theme.of(context).textTheme).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const FuturisticHomePage(),
    );
  }
}

class FuturisticHomePage extends StatefulWidget {
  const FuturisticHomePage({super.key});

  @override
  State<FuturisticHomePage> createState() => _FuturisticHomePageState();
}

class _FuturisticHomePageState extends State<FuturisticHomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // YA NO HAY APPBAR AQUÍ. 
      // El contenido empieza desde el pixel 0 (arriba del todo).
      extendBodyBehindAppBar: true, 
      
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SECCIÓN 1: HERO CON VIDEO + NAVBAR FLOTANTE
            const HeroVideoSection(),

            // SECCIÓN 2: ESTADÍSTICAS
            // (Esta sección tiene el arreglo de fondo sólido para tapar la franja)
            const StatStrip(),

            const SizedBox(height: 80),

            // SECCIÓN 3: SERVICIOS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(
                      title: "ECOSISTEMA DE", subtitle: "SEGURIDAD"),
                  const SizedBox(height: 30),
                  const ServicesGrid(),
                ],
              ),
            ),

            const SizedBox(height: 100),
            const TechShowcase(),
            const SizedBox(height: 100),
            const ContactFormFuturistic(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

// ---------------- WIDGET DE VIDEO + NAVBAR FLOTANTE ----------------

class HeroVideoSection extends StatefulWidget {
  const HeroVideoSection({super.key});

  @override
  State<HeroVideoSection> createState() => _HeroVideoSectionState();
}

class _HeroVideoSectionState extends State<HeroVideoSection> {
  late VideoPlayerController _controller;
  bool _initialized = false;
  final String videoUrl =
      'https://ralsecurity.cl/wp-content/uploads/2026/01/VideoPublicitariocompr.mp4';

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
      ..initialize().then((_) {
        _controller.setLooping(true);
        _controller.setVolume(0);
        _controller.play();
        setState(() => _initialized = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 700,
      width: double.infinity,
      // SEGURIDAD 1: ClipRect corta cualquier sobrante del video
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // CAPA 1: VIDEO
            _initialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  )
                : Container(color: const Color(0xFF050511)),

            // CAPA 2: OVERLAY OSCURO
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.8), // Más oscuro arriba para el menú
                      Colors.black.withOpacity(0.3), // Transparente al medio
                      const Color(0xFF050511),       // Fundido final con el fondo
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // CAPA 3: TEXTO CENTRAL
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 80), // Espacio extra para no chocar con menú
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFB31B2C)),
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xFFB31B2C).withOpacity(0.1),
                      ),
                      child: const Text(
                        "SYSTEMS ONLINE • 24/7",
                        style: TextStyle(
                            color: Color(0xFFB31B2C),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Colors.white, Color(0xFFAAAAAA)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ).createShader(bounds),
                      child: Text(
                        "PROTECCIÓN\nINTELIGENTE",
                        style: GoogleFonts.exo2(
                          fontSize: 56,
                          height: 1.0,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Soluciones de seguridad táctica y monitoreo digital para el mundo moderno. Tu tranquilidad es nuestro algoritmo.",
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        color: Colors.grey[300],
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 40),
                    const GlowingButton(text: "SOLICITAR ANÁLISIS"),
                  ],
                ),
              ),
            ),

            // CAPA 4: NAVBAR FLOTANTE (LOGO + MENÚ)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // LOGO (Izquierda)
                      SizedBox(
                        height: 100, // Ajusta tamaño del logo
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      
                      // MENÚ (Derecha)
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFB31B2C).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: const Color(0xFFB31B2C).withOpacity(0.3)),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.menu, color: Color(0xFFB31B2C)),
                          onPressed: () {},
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GlowingButton extends StatelessWidget {
  final String text;
  const GlowingButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB31B2C).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFB31B2C),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, size: 18),
          ],
        ),
      ),
    );
  }
}

// ---------------- SECCIÓN ESTADÍSTICAS (SEGURIDAD 2: FONDO OPACO) ----------------

class StatStrip extends StatelessWidget {
  const StatStrip({super.key});

  @override
  Widget build(BuildContext context) {
    // Este Container con color sólido tapa cualquier desbordamiento del video anterior
    return Container(
      width: double.infinity,
      color: const Color(0xFF050511), // <--- TAPA EL OVERFLOW
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 30),
        color: Colors.white.withOpacity(0.03), 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            StatItem(number: "15+", label: "AÑOS EXP."),
            StatItem(number: "ACREDITACIÓN", label: "OS10"),
            StatItem(number: "24/7", label: "MONITOREO"),
          ],
        ),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  final String number;
  final String label;
  const StatItem({super.key, required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(number,
            style: GoogleFonts.oxanium(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFB31B2C))),
        Text(label,
            style: const TextStyle(
                fontSize: 12, color: Colors.grey, letterSpacing: 1.5)),
      ],
    );
  }
}

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: const [
        FuturisticCard(
            icon: FontAwesomeIcons.userShield,
            title: "Guardias Élite",
            desc: "Personal acreditado PDI/OS10."),
        FuturisticCard(
            icon: FontAwesomeIcons.towerBroadcast,
            title: "Monitoreo AI",
            desc: "Vigilancia remota inteligente."),
        FuturisticCard(
            icon: FontAwesomeIcons.dog,
            title: "Unidad K9",
            desc: "Binomio canino táctico."),
        FuturisticCard(
            icon: FontAwesomeIcons.helicopter,
            title: "Vigilancia Aérea",
            desc: "Drones de patrullaje nocturno."),
      ],
    );
  }
}

class FuturisticCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const FuturisticCard(
      {super.key, required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 350),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: const Color(0xFFB31B2C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: const Color(0xFFB31B2C), size: 24),
          ),
          const SizedBox(height: 20),
          Text(title,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(desc, style: TextStyle(color: Colors.grey[500], height: 1.5)),
          const SizedBox(height: 20),
          Row(
            children: const [
              Text("DETALLES",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward_ios,
                  size: 10, color: Color(0xFFB31B2C))
            ],
          )
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const SectionTitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                color: Color(0xFFB31B2C),
                fontSize: 14,
                letterSpacing: 2,
                fontWeight: FontWeight.bold)),
        Text(subtitle,
            style: GoogleFonts.exo2(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        Container(
            width: 60,
            height: 4,
            color: const Color(0xFFB31B2C),
            margin: const EdgeInsets.only(top: 10)),
      ],
    );
  }
}

class TechShowcase extends StatelessWidget {
  const TechShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF050511), Color(0xFF0A0A2A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const Icon(FontAwesomeIcons.fingerprint,
              size: 60, color: Colors.white10),
          const SizedBox(height: 20),
          const Text("TECNOLOGÍA DE PUNTA",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text(
            "Integramos sistemas de GPS, sensores biométricos y análisis de datos en tiempo real.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[400], height: 1.6),
          ),
        ],
      ),
    );
  }
}

class ContactFormFuturistic extends StatelessWidget {
  const ContactFormFuturistic({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: const Color(0xFF151525),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFB31B2C).withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("HABLEMOS",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            const CustomTextField(label: "Nombre Corporativo"),
            const SizedBox(height: 20),
            const CustomTextField(label: "Email"),
            const SizedBox(height: 20),
            const CustomTextField(label: "Requerimiento", maxLines: 3),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("INICIAR PROTOCOLO",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final int maxLines;
  const CustomTextField({super.key, required this.label, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey[600]),
        filled: true,
        fillColor: const Color(0xFF0A0A15),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFB31B2C))),
      ),
    );
  }
}
