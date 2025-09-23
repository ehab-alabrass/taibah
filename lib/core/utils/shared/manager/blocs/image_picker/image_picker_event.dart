import 'package:equatable/equatable.dart';


class ImagePickerEvent extends Equatable {
  const ImagePickerEvent();

  @override

  List<Object?> get props => [];



}


class CameraCapture extends ImagePickerEvent{


}

class GalleryImagePicker extends ImagePickerEvent{

}

class DeleteImage extends ImagePickerEvent{

}