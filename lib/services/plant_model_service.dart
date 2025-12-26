import 'dart:convert';
import 'package:http/http.dart' as http;

class PlantModelService {
  // TODO: Replace with your deployed backend URL (Render)
  static const String apiUrl = "https://rttm-backend.onrender.com/predict";

  static Future<String> predict(String imagePath, {bool isUzbek = true}) async {
    var request = http.MultipartRequest("POST", Uri.parse(apiUrl));
    request.files.add(await http.MultipartFile.fromPath("file", imagePath));
    var response = await request.send();
    var respStr = await response.stream.bytesToString();
    var data = jsonDecode(respStr);
    String label = data['label'] ?? "Unknown";

    // Tarjima funksiyasi
    return _translateLabel(label, isUzbek);
  }

  static String _translateLabel(String label, bool isUzbek) {
    if (!isUzbek) return label.replaceAll('_', ' ');

    final translations = {
      "Tomato___Early_blight": "Pomidor — Erta dog‘ kasalligi",
      "Tomato___Late_blight": "Pomidor — Kech dog‘kasalligi",
      "Tomato___Leaf_Mold": "Pomidor — Barg mog‘ori",
      "Tomato___Bacterial_spot": "Pomidor — Bakterial dog‘",
      "Tomato___healthy": "Pomidor — sog‘lom",
      "Corn___Gray_leaf_spot": "Makkajo‘xori — Kulrang barg dog‘i",
      "Corn___Common_rust": "Makkajo‘xori — Oddiy zang kasalligi",
      "Corn___healthy": "Makkajo‘xori — sog‘lom",
      "Unknown": "Noma’lum"
    };

    return translations[label] ?? label.replaceAll('_', ' ');
  }
}
