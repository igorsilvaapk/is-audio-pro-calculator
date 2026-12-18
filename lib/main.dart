import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const IsAudioProApp());

enum AudioMode { professional, automotive }
enum AppLanguage { pt, en, es }

class IsAudioProApp extends StatefulWidget {
  const IsAudioProApp({super.key});

  @override
  State<IsAudioProApp> createState() => _IsAudioProAppState();
}

class _IsAudioProAppState extends State<IsAudioProApp> {
  AppLanguage language = AppLanguage.pt;

  Locale get locale => switch (language) {
        AppLanguage.pt => const Locale('pt', 'BR'),
        AppLanguage.en => const Locale('en'),
        AppLanguage.es => const Locale('es'),
      };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IS ÁUDIO PRO CALCULATOR',
      locale: locale,
      supportedLocales: const [
        Locale('pt', 'BR'),
        Locale('en'),
        Locale('es'),
      ],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF080D18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF168BFF),
          brightness: Brightness.dark,
          surface: const Color(0xFF101A2B),
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF14233A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: HomeScreen(
        language: language,
        onLanguageChanged: (value) => setState(() => language = value),
      ),
    );
  }
}

class Copy {
  static const data = {
    AppLanguage.pt: {
      'subtitle': 'PROFESSIONAL & AUTOMOTIVE AUDIO',
      'choose': 'Escolha seu ambiente',
      'professional': 'Áudio profissional',
      'automotive': 'Som automotivo',
      'simple': 'Modo simples',
      'advanced': 'Modo avançado',
      'calculator': 'Calculadora de tensão e potência',
      'power': 'Potência (W RMS)',
      'impedance': 'Impedância (Ω)',
      'calculate': 'Calcular',
      'voltage': 'Tensão RMS',
      'peak': 'Tensão de pico senoidal',
      'current': 'Corrente RMS estimada',
      'formula': 'Fórmulas: V = √(P × R)  •  I = √(P ÷ R)',
      'note': 'Estimativa para carga resistiva nominal. A impedância real do alto-falante varia com a frequência; confirme os dados do fabricante e meça o sistema antes de ajustar o limiter.',
      'language': 'Idioma',
      'mode': 'Ambiente selecionado',
      'back': 'Voltar',
      'tools': 'Ferramentas iniciais',
      'coming': 'Em desenvolvimento',
    },
    AppLanguage.en: {
      'subtitle': 'PROFESSIONAL & AUTOMOTIVE AUDIO',
      'choose': 'Choose your environment',
      'professional': 'Professional audio',
      'automotive': 'Car audio',
      'simple': 'Simple mode',
      'advanced': 'Advanced mode',
      'calculator': 'Voltage and power calculator',
      'power': 'Power (W RMS)',
      'impedance': 'Impedance (Ω)',
      'calculate': 'Calculate',
      'voltage': 'RMS voltage',
      'peak': 'Sinusoidal peak voltage',
      'current': 'Estimated RMS current',
      'formula': 'Formulas: V = √(P × R)  •  I = √(P ÷ R)',
      'note': 'Estimate for a nominal resistive load. Real loudspeaker impedance varies with frequency; verify manufacturer data and measure the system before setting a limiter.',
      'language': 'Language',
      'mode': 'Selected environment',
      'back': 'Back',
      'tools': 'Starter tools',
      'coming': 'Coming soon',
    },
    AppLanguage.es: {
      'subtitle': 'AUDIO PROFESIONAL Y AUTOMOTRIZ',
      'choose': 'Elija su entorno',
      'professional': 'Audio profesional',
      'automotive': 'Audio para automóvil',
      'simple': 'Modo sencillo',
      'advanced': 'Modo avanzado',
      'calculator': 'Calculadora de tensión y potencia',
      'power': 'Potencia (W RMS)',
      'impedance': 'Impedancia (Ω)',
      'calculate': 'Calcular',
      'voltage': 'Tensión RMS',
      'peak': 'Tensión pico sinusoidal',
      'current': 'Corriente RMS estimada',
      'formula': 'Fórmulas: V = √(P × R)  •  I = √(P ÷ R)',
      'note': 'Estimación para una carga resistiva nominal. La impedancia real del altavoz varía con la frecuencia; confirme los datos del fabricante y mida el sistema antes de ajustar el limitador.',
      'language': 'Idioma',
      'mode': 'Entorno seleccionado',
      'back': 'Volver',
      'tools': 'Herramientas iniciales',
      'coming': 'En desarrollo',
    },
  };

  static String t(AppLanguage lang, String key) =>
      data[lang]![key] ?? key;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.language,
    required this.onLanguageChanged,
  });

  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AudioMode? selectedMode;
  bool advanced = false;

  String tr(String key) => Copy.t(widget.language, key);

  @override
  Widget build(BuildContext context) {
    final modeName = selectedMode == AudioMode.professional
        ? tr('professional')
        : tr('automotive');

    return Scaffold(
      appBar: AppBar(
        title: const Text('IS ÁUDIO PRO'),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: tr('language'),
            icon: const Icon(Icons.language),
            onSelected: widget.onLanguageChanged,
            itemBuilder: (_) => const [
              PopupMenuItem(value: AppLanguage.pt, child: Text('🇧🇷 Português')),
              PopupMenuItem(value: AppLanguage.en, child: Text('🇺🇸 English')),
              PopupMenuItem(value: AppLanguage.es, child: Text('🇪🇸 Español')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: selectedMode == null
            ? _modePicker()
            : _toolMenu(modeName),
      ),
    );
  }

  Widget _modePicker() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 22),
        const Icon(Icons.graphic_eq, size: 76, color: Color(0xFF38A5FF)),
        const SizedBox(height: 12),
        const Text(
          'IS ÁUDIO PRO\nCALCULATOR',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          tr('subtitle'),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFF8CA7C9), letterSpacing: 1),
        ),
        const SizedBox(height: 38),
        Text(tr('choose'),
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _modeCard(
          icon: Icons.speaker_group,
          title: tr('professional'),
          subtitle: 'PA • Shows • Igrejas • Estúdios',
          mode: AudioMode.professional,
        ),
        const SizedBox(height: 12),
        _modeCard(
          icon: Icons.directions_car_filled,
          title: tr('automotive'),
          subtitle: 'Paredões • Trio • Sistemas internos',
          mode: AudioMode.automotive,
        ),
      ],
    );
  }

  Widget _modeCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required AudioMode mode,
  }) {
    return Card(
      color: const Color(0xFF142B49),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => selectedMode = mode),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, size: 42, color: const Color(0xFF38A5FF)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(subtitle,
                        style: const TextStyle(color: Color(0xFFB5C8E0))),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF38A5FF)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toolMenu(String modeName) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextButton.icon(
          onPressed: () => setState(() => selectedMode = null),
          icon: const Icon(Icons.arrow_back),
          label: Text(tr('back')),
          style: TextButton.styleFrom(alignment: Alignment.centerLeft),
        ),
        Text(modeName,
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(tr('tools'), style: const TextStyle(color: Color(0xFF8CA7C9))),
        const SizedBox(height: 18),
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(value: false, label: Text(tr('simple'))),
            ButtonSegment(value: true, label: Text(tr('advanced'))),
          ],
          selected: {advanced},
          onSelectionChanged: (value) =>
              setState(() => advanced = value.first),
        ),
        const SizedBox(height: 18),
        Card(
          child: ListTile(
            leading: const Icon(Icons.calculate, color: Color(0xFF38A5FF)),
            title: Text(tr('calculator')),
            subtitle: Text(advanced ? tr('advanced') : tr('simple')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => VoltageCalculator(
                  language: widget.language,
                  advanced: advanced,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        for (final title in [
          'Limiter / Peak / RMS',
          'Crossover e filtros',
          'Impedância série e paralelo',
          'Sistema completo',
          'Banco de equipamentos',
        ])
          Card(
            child: ListTile(
              leading: const Icon(Icons.tune, color: Color(0xFF527CA8)),
              title: Text(title),
              trailing: Text(tr('coming'),
                  style: const TextStyle(
                      color: Color(0xFF8CA7C9), fontSize: 11)),
            ),
          ),
        const SizedBox(height: 18),
        const Text(
          'IS ÁUDIO PRO CALCULATOR • versão inicial 0.1.0',
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF627B9A), fontSize: 11),
        ),
      ],
    );
  }
}

class VoltageCalculator extends StatefulWidget {
  const VoltageCalculator({
    super.key,
    required this.language,
    required this.advanced,
  });

  final AppLanguage language;
  final bool advanced;

  @override
  State<VoltageCalculator> createState() => _VoltageCalculatorState();
}

class _VoltageCalculatorState extends State<VoltageCalculator> {
  final powerController = TextEditingController(text: '1500');
  final impedanceController = TextEditingController(text: '4');
  double? voltage;
  double? peak;
  double? current;
  String? error;

  String tr(String key) => Copy.t(widget.language, key);

  @override
  void dispose() {
    powerController.dispose();
    impedanceController.dispose();
    super.dispose();
  }

  void calculate() {
    final power = double.tryParse(powerController.text.replaceAll(',', '.'));
    final impedance =
        double.tryParse(impedanceController.text.replaceAll(',', '.'));

    setState(() {
      error = null;
      voltage = null;
      peak = null;
      current = null;

      if (power == null || impedance == null ||
          !power.isFinite || !impedance.isFinite ||
          power <= 0 || impedance <= 0) {
        error = widget.language == AppLanguage.en
            ? 'Enter valid positive numbers.'
            : widget.language == AppLanguage.es
                ? 'Introduzca números positivos válidos.'
                : 'Informe valores numéricos positivos válidos.';
        return;
      }

      voltage = (power * impedance).sqrt();
      peak = voltage! * 1.41421356237;
      current = (power / impedance).sqrt();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('calculator'))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.electrical_services,
              size: 54, color: Color(0xFF38A5FF)),
          const SizedBox(height: 14),
          _numberField(powerController, tr('power')),
          const SizedBox(height: 14),
          _numberField(impedanceController, tr('impedance')),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(tr('calculate')),
          ),
          if (error != null) ...[
            const SizedBox(height: 12),
            Text(error!, style: const TextStyle(color: Colors.redAccent)),
          ],
          if (voltage != null) ...[
            const SizedBox(height: 22),
            _resultCard(tr('voltage'), voltage!, 'V RMS', highlight: true),
            const SizedBox(height: 10),
            _resultCard(tr('peak'), peak!, 'V peak'),
            const SizedBox(height: 10),
            _resultCard(tr('current'), current!, 'A RMS'),
            if (widget.advanced) ...[
              const SizedBox(height: 18),
              SelectableText(tr('formula'),
                  style: const TextStyle(color: Color(0xFF8CA7C9))),
            ],
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF332A17),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF80622A)),
              ),
              child: Text(
                tr('note'),
                style: const TextStyle(color: Color(0xFFFFDFA3), height: 1.4),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _numberField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _resultCard(String label, double value, String unit,
      {bool highlight = false}) {
    return Card(
      color: highlight ? const Color(0xFF123A61) : const Color(0xFF101A2B),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Color(0xFFB5C8E0))),
            const SizedBox(height: 6),
            Text(
              '${value.toStringAsFixed(2)} $unit',
              style: TextStyle(
                fontSize: highlight ? 27 : 21,
                fontWeight: FontWeight.bold,
                color: highlight ? const Color(0xFF70BDFF) : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on double {
  double sqrt() {
    if (this < 0) throw ArgumentError('Cannot calculate square root of negative number');
    if (this == 0) return 0;
    double x = this;
    double next = (x + 1) / 2;
    while ((next - x).abs() > 1e-12) {
      x = next;
      next = (x + this / x) / 2;
    }
    return x;
  }
}
