import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';

// A screen that allows users to take a picture using a given camera.
class TakePictureScreen extends StatefulWidget {
  const TakePictureScreen({
    super.key,
    required this.camera,
  });

  final CameraDescription camera;

  @override
  TakePictureScreenState createState() => TakePictureScreenState();
}

class TakePictureScreenState extends State<TakePictureScreen> {
  late CameraController? _controller;
  late Future<void> _initializeControllerFuture;
  var pauseCamera = 0;
  var stopCamera = false;

  @override
  void initState() {
    super.initState();
    // To display the current output from the Camera,
    // create a CameraController.
    _controller = CameraController(
      // Get a specific camera from the list of available cameras.
      widget.camera,
      // Define the resolution to use.
      ResolutionPreset.medium,
    );

    // Next, initialize the controller. This returns a Future.
    _initializeControllerFuture = _controller!.initialize();
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.
    _controller!.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Take a picture')),
      // You must wait until the controller is initialized before displaying the
      // camera preview. Use a FutureBuilder to display a loading spinner until the
      // controller has finished initializing.
      body: _controller==null ?
      Column(
        children: [
          const Text(
            'Please restart the preview',
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.pause,
                  color: Colors.grey,
                ),
                onPressed: (){
                  null;
                },
              ),
              IconButton(
            icon: const Icon(
              Icons.play_arrow,
              color: Colors.green,
            ),
            onPressed: () async {

              if (_controller == null) {
                _controller = CameraController(
                  widget.camera,
                  ResolutionPreset.medium,
                );
                _initializeControllerFuture = _controller!.initialize();
              }

              setState(() {
                stopCamera=false;
              });

              //_endStream();
              //Navigator.pop(context);
            },
          )]),
        ],
      )
          :FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Column(
              children: [
                Expanded(child: CameraPreview(_controller!)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.pause,
                        color: Colors.blue,
                      ),
                      onPressed: () async {
                        pauseCamera++;
                        pauseCamera.isOdd
                            ? _controller!.pausePreview()
                            : _controller!.resumePreview();
                      },
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.stop,
                        color: Colors.red,
                      ),
                      onPressed: () async {
                          _controller!.dispose();
                          _controller=null;
                        //_endStream();
                        //Navigator.pop(context);
                          setState(() {
                            stopCamera=true;
                          });
                      },
                    ),
                  ],
                ),
              ],
            );
          } else {
            // Otherwise, display a loading indicator.
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton:
          FloatingActionButton(
            heroTag: "btn1",
            // Provide an onPressed callback.
            onPressed: () async {
              // Take the Picture in a try / catch block. If anything goes wrong,
              // catch the error.
              try {
                // Ensure that the camera is initialized.
                await _initializeControllerFuture;

                // Attempt to take a picture and get the file `image`
                // where it was saved.
                final image = await _controller!.takePicture();
                if (!mounted) return;

                // If the picture was taken, display it on a new screen.
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => DisplayPictureScreen(
                      // Pass the automatically generated path to
                      // the DisplayPictureScreen widget.
                      imagePath: image.path,
                    ),
                  ),
                );
              } catch (e) {
                // If an error occurs, log the error to the console.
                print(e);
              }
            },
            child: const Icon(Icons.camera_alt),
          ),
    );
  }
}

// A widget that displays the picture taken by the user.
class DisplayPictureScreen extends StatelessWidget {
  final String imagePath;

  const DisplayPictureScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Display the Picture')),
      // The image is stored as a file on the device. Use the `Image.file`
      // constructor with the given path to display the image.
      body: Image.network(imagePath),
      floatingActionButton:
      FloatingActionButton(
        heroTag: "btn9",
        // Provide an onPressed callback.
        onPressed: () async {
          final http.Response response = await http.get(Uri.parse(imagePath));

          final dir = await getTemporaryDirectory();

          // Create an image name
          var filename = '${dir.path}/image.png';

          final file = File(filename);
          await file.writeAsBytes(response.bodyBytes);
          final params = SaveFileDialogParams(sourceFilePath: file.path);
          final finalPath = await FlutterFileDialog.saveFile(params: params);

          //final bytes = response.bodyBytes;

        /*
          await FileSaver.instance.saveAs(
            name : 'my_image.jpg',
            bytes: Uint8List.fromList(f),
            ext : 'jpg',
              mimeType: MimeType.jpeg);
              */
        },


        child: const Icon(Icons.save),
      ),
    );
  }
}
