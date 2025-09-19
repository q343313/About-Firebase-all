

import 'package:allaboutfirebase/repository/imagerepository/imagerepository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

part 'imagestates.dart';
part 'imageevents.dart';


class ImageBloc extends Bloc<ImageEvent,ImageStates>{
  final ImageRepository imageRepository;
  ImageBloc(this.imageRepository):super(ImageStates()){
    on<CameraCaptuere>(_cameraimage);
    on<GalleryCapture>(_galleryimage);
    on<DeleteImage>(_deleteimage);
  }

  _cameraimage(CameraCaptuere event,Emitter<ImageStates>emit)async{
    final image = await imageRepository.cameraimage();
    emit(state.copyWith(image: image));
  }

  _galleryimage(GalleryCapture event,Emitter<ImageStates>emit)async{
    final image = await imageRepository.galleryimage();
    emit(state.copyWith(image: image));
  }

  _deleteimage(DeleteImage event,Emitter<ImageStates>emit){
    emit(state.copyWith(image: null));
  }
}
