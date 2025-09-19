


part of 'imagesbloc.dart';

abstract class ImageEvent extends Equatable{
  @override
  List<Object>get props => [];
}



class CameraCaptuere extends ImageEvent{}
class GalleryCapture extends ImageEvent{}
class DeleteImage extends ImageEvent{}