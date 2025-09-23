import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';


class ImagePickerState extends Equatable{
  final XFile? file;


   const ImagePickerState(
    this.file
  );
   factory ImagePickerState.newImage(){
     return const ImagePickerState(null);
   }


  @override

  List<Object?> get props => [file];


}


