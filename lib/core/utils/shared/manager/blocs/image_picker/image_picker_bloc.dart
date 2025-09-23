import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taibah/core/utils/helpers/image_picker_helper.dart';

import 'image_picker_event.dart';
import 'image_picker_state.dart';



class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {

  final ImagePickerHelper imagePickerHelper;



  ImagePickerBloc(this.imagePickerHelper) : super( ImagePickerState.newImage()){

    on<CameraCapture>(cameraCapture);
    on<GalleryImagePicker>(galleryImagePicker);
    on<DeleteImage>(deleteImage);
  }
Future<void> cameraCapture(CameraCapture event , Emitter<ImagePickerState> states) async{
    XFile? file = await imagePickerHelper.cameraCapture();
    emit(ImagePickerState(file));
}

Future<void> galleryImagePicker (GalleryImagePicker event , Emitter<ImagePickerState> states)async{
    XFile ? file = await imagePickerHelper.galleryImagePicker();
    emit(ImagePickerState(file));

}

void deleteImage (DeleteImage event ,Emitter<ImagePickerState> states) {
  log('delete event pressed');
    emit(ImagePickerState.newImage());
}


}
