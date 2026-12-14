import 'package:image_picker/image_picker.dart';

class ImagePickerUtil {
  const ImagePickerUtil();

  static Future<XFile?> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: source);
    return pickedImage;
  }
}
