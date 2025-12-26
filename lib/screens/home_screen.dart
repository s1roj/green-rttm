import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/plant_model_service.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isUzbek;
  final VoidCallback toggleLanguage;

  const HomeScreen({
    super.key,
    required this.isUzbek,
    required this.toggleLanguage,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  XFile? _image;
  bool _loading = false;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _loading = true);

      final result = await PlantModelService.predict(
        image.path,
        isUzbek: widget.isUzbek,
      );

      setState(() => _loading = false);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            result: result,
            isUzbek: widget.isUzbek,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isUzbek ? 'Bosh sahifa' : 'Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: widget.toggleLanguage,
          ),
        ],
      ),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: _pickImage,
                child: Text(
                  widget.isUzbek
                      ? "O‘simlik rasmini tanlang"
                      : "Select plant image",
                ),
              ),
      ),
    );
  }
}
