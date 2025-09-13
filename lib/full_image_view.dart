import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For saving images locally
import 'package:open_file/open_file.dart';
import 'dart:io'; // For file operations
import 'dart:typed_data'; // For handling binary data
import 'package:path_provider/path_provider.dart'; // For file storage
import 'package:http/http.dart' as http;
import 'package:ce_stock/utils/constant.dart'; // For downloading the image

class FullImageDialogBox extends StatefulWidget {
  FullImageDialogBox({Key? key, required this.imageMain}) : super(key: key);

  final String imageMain;

  @override
  _FullImageDialogBoxState createState() => _FullImageDialogBoxState();
}

class _FullImageDialogBoxState extends State<FullImageDialogBox> {
  Future<void> _downloadImage() async {
    try {
      final response = await http.get(Uri.parse(widget.imageMain));
      if (response.statusCode == 200) {
        final Uint8List bytes = response.bodyBytes;

        // Get the directory to save the file
        final directory = await getApplicationDocumentsDirectory();
                final String timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');

        final filePath = '${directory.path}/downloaded_image_$timestamp.jpg';

        // Save the file
        final file = File(filePath);
        await file.writeAsBytes(bytes);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image downloaded successfully: $filePath'),
            action: SnackBarAction(
              label: 'Open',
              onPressed: () {
                   OpenFile.open(filePath);
                // You can add logic to open the file if needed
              },
            ),
          ),
        );
      } else {
        throw Exception('Failed to download image');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Photo",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.download, color: Colors.white),
            onPressed: _downloadImage,
          ),
        ],
      ),
      body: Container(
        child: Image.network(
          widget.imageMain,
          height: double.infinity,
          width: double.infinity,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.broken_image, color: Colors.grey, size: 50);
          },
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: progress.expectedTotalBytes != null
                    ? progress.cumulativeBytesLoaded /
                        (progress.expectedTotalBytes ?? 1)
                    : null,
              ),
            );
          },
        ),
      ),
    );
  }
}
