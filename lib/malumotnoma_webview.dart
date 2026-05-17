// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MalumotnomaSahifasi(),
//     );
//   }
// }

// class MalumotnomaSahifasi extends StatefulWidget {
//   const MalumotnomaSahifasi({super.key});
//   @override
//   State<MalumotnomaSahifasi> createState() => _MalumotnomaSahifasiState();
// }

// class _MalumotnomaSahifasiState extends State<MalumotnomaSahifasi> {
//   late final WebViewController _controller;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadHtml();
//   }

//   Future<void> _loadHtml() async {
//     // Assets dan HTML faylni o'qib olamiz
//     final htmlContent = await rootBundle.loadString('assets/malumotnoma.html');

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (_) => setState(() => _isLoading = false),
//         ),
//       )
//       ..loadHtmlString(htmlContent); // HTML stringni to'g'ridan yuklaydi

//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Ma'lumotnoma"),
//         backgroundColor: const Color(0xFF1A3C6E),
//         foregroundColor: Colors.white,
//       ),
//       body: Stack(
//         children: [
//           WebViewWidget(controller: _controller),
//           if (_isLoading)
//             const Center(
//               child: CircularProgressIndicator(color: Color(0xFF1A3C6E)),
//             ),
//         ],
//       ),
//     );
//   }
// }
