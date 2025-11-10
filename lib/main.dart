import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Main App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      home: Scaffold(
        appBar: AppBar(title: Text('Main App')),
        body: Container(
          padding: EdgeInsets.all(8.0),
          width: double.maxFinite,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20,
            children: [ImageNetworkComponent(), SvgComponent()],
          ),
        ),
      ),
    );
  }
}

/// ex image network component
/// https://stackoverflow.com/questions/68522400/how-to-use-image-network-component-in-flutter
class ImageNetworkComponent extends StatelessWidget {
  const ImageNetworkComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://picsum.photos/200/300',
      height: 100,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
    );
  }
}

/// ex svg vomponent
///https://storage.googleapis.com/cms-storage-bucket/flutter-logo.6a07d8a62f4308d2b854.svg
class SvgComponent extends StatelessWidget {
  const SvgComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.network(
      'https://storage.googleapis.com/cms-storage-bucket/flutter-logo.6a07d8a62f4308d2b854.svg',
      height: 50,
    );
  }
}

/// try image asset
/// let`s make component image asset
/// url : assets/images/android.png
class ImageAssetsComponent extends StatelessWidget {
  const ImageAssetsComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset('assets/images/android.png', height: 100);
  }
}
