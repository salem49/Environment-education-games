import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

class ImageClassifierPage extends StatefulWidget {
  @override
  _ImageClassifierPageState createState() => _ImageClassifierPageState();
}

class _ImageClassifierPageState extends State<ImageClassifierPage> {
  File? _image;
  String? _result;
  double? _confidence;
  bool _loading = false;

  final ImagePicker _picker = ImagePicker();

  // 📂 Galerie
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _loading = true;
        _result = null;
        _confidence = null;
      });

      await predictImage(_image!);
    }
  }

  // 📸 Caméra
  Future<void> _takePhoto() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _loading = true;
        _result = null;
        _confidence = null;
      });

      await predictImage(_image!);
    }
  }

  // 🔮 Appel API
  Future<void> predictImage(File imageFile) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('http://127.0.0.1:8000/predict')
        , // Android Emulator
      );

      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

      var response = await request.send();

      if (response.statusCode == 200) {
        final responseData = await response.stream.bytesToString();
        final jsonData = json.decode(responseData);

        setState(() {
          _result = jsonData['class'];
          _confidence = (jsonData['confidence'] as num).toDouble();
          _loading = false;
        });
      } else {
        throw Exception("Erreur API");
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Classifieur OR'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 300,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: _image != null
                    ? Image.file(_image!, fit: BoxFit.cover)
                    : Icon(Icons.image, size: 60, color: Colors.grey),
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _loading ? null : _takePhoto,
                    icon: Icon(Icons.camera_alt),
                    label: Text('Caméra'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton.icon(
                    onPressed: _loading ? null : _pickImage,
                    icon: Icon(Icons.photo_library),
                    label: Text('Galerie'),
                  ),
                ],
              ),

              SizedBox(height: 20),

              if (_loading) CircularProgressIndicator(),

              if (_result != null && !_loading)
                Container(
                  margin: EdgeInsets.only(top: 20),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _result == 'O'
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Résultat',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      Text(
                        _result == 'O'
                            ? '🟢 ORGANIQUE'
                            : '🔴 NON ORGANIQUE',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _result == 'O'
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Confiance : ${_confidence?.toStringAsFixed(1)}%',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
