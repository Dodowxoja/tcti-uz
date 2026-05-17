import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui_web' as ui;
import 'dart:html' as html;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MalumotnomaSahifasi(),
    );
  }
}

class MalumotnomaSahifasi extends StatefulWidget {
  const MalumotnomaSahifasi({super.key});
  @override
  State<MalumotnomaSahifasi> createState() => _MalumotnomaSahifasiState();
}

class _MalumotnomaSahifasiState extends State<MalumotnomaSahifasi> {
  bool _isLoading = true;
  final String _viewId = 'html-view-${DateTime.now().millisecondsSinceEpoch}';

  @override
  void initState() {
    super.initState();
    _loadHtml();
  }

  Future<void> _loadHtml() async {
    // Assets dan HTML o'qib olamiz
    final htmlContent = await rootBundle.loadString('assets/malumotnoma.html');

    // IFrame yaratamiz
    final iframe = html.IFrameElement()
      ..srcdoc = htmlContent
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%';

    // Flutter Web ga ro'yxatdan o'tkazamiz
    ui.platformViewRegistry.registerViewFactory(
      _viewId,
      (int id) => iframe,
    );

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Ma'lumotnoma"),
      //   backgroundColor: const Color(0xFF1A3C6E),
      //   foregroundColor: Colors.white,
      // ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF1A3C6E)),
            )
          : HtmlElementView(viewType: _viewId),
    );
  }
}
