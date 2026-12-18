# IS ÁUDIO PRO CALCULATOR — protótipo inicial

Projeto Flutter multiplataforma (Android e iOS).

## O que já está implementado
- Identidade visual azul e preta.
- Seleção entre Áudio Profissional e Som Automotivo.
- Alternância entre modo simples e avançado.
- Idiomas: português, inglês e espanhol para as telas iniciais.
- Calculadora de potência, impedância, tensão RMS, tensão de pico senoidal e corrente RMS estimada.

## Requisitos
- Flutter SDK instalado (canal stable).
- Android: Android Studio e Android SDK.
- iOS: macOS com Xcode instalado e configurado.

## Executar
Na pasta do projeto:

```bash
flutter pub get
flutter run
```

## Gerar Android
```bash
flutter build apk --release
```
O APK será gerado em `build/app/outputs/flutter-apk/app-release.apk`.

## Gerar iOS
Em um Mac:
```bash
flutter build ios --release
```
A publicação exige configuração de assinatura, certificados e conta Apple Developer.

## Observações técnicas
A calculadora usa:
- Vrms = sqrt(P × R)
- Vpico = Vrms × sqrt(2)
- Irms = sqrt(P ÷ R)

Os resultados são estimativas para carga resistiva nominal. Alto-falantes têm impedância complexa e variável com a frequência. A tensão calculada não deve ser tratada isoladamente como ajuste final de limiter. Para proteção real, será necessário considerar dados do fabricante, curva de impedância, excursão, filtros, calibração do DSP e medições do sistema.

## Próximas etapas sugeridas
1. Testes e validação dos cálculos.
2. Cálculo de associação série/paralelo e impedância por canal.
3. Projeto de limiter com conversão correta entre tensão, dBu/dBV/dBFS e calibração do DSP.
4. Cadastro/importação de equipamentos.
5. Projeto de sistema completo, crossover, filtros, delay e alinhamento.
6. Testes em dispositivos Android e iOS.
