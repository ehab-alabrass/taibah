import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/track/data/data_sources/remote/location_remote_data_source.dart';
import 'package:taibah/features/track/data/repositories/location_repository_impl.dart';
import 'package:taibah/features/track/domain/entities/users_locations_entity.dart';
import 'package:taibah/features/track/domain/use_cases/update_guide_location_use_case.dart';
import 'package:taibah/features/track/presentation/manager/blocs/update_guide_location/update_guide_location_bloc.dart';

import '../../../../core/params/location_param.dart';

class MapGuideLocation extends StatefulWidget {
  final OneUserLocationEntity user;
  const MapGuideLocation({super.key,required this.user});

  @override
  State<MapGuideLocation> createState() => MapGuideLocationState();
}

class MapGuideLocationState extends State<MapGuideLocation> {
  LocationParam? param  ;
  final Completer<GoogleMapController> _controller =
  Completer<GoogleMapController>();
  GoogleMapController? _mapController;
  late Marker myLocation;
  late Marker destination;

  LatLng? _currentPosition;
  LatLng?_destinationPosition;

  final Location _location = Location();
  @override
  void initState() {
    super.initState();

    _getLocation();
  }

  Future<void> _getLocation() async {
    PermissionStatus permissionGranted;
    bool serviceEnabled;

    // Check if location service is enabled
    serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        log('enabled service');
        return;
      }
    }

    // Check permission status
    permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        log('permission dined');
        return;
      }
    }

    // Fetch current location
    final locationData = await _location.getLocation();
    param = LocationParam.setParam(locationData.longitude.toString(), locationData.latitude.toString());
    setState(() {
      _currentPosition =
          LatLng(locationData.latitude!, locationData.longitude!);
      _destinationPosition = LatLng(locationData.latitude!, locationData.longitude!+0.01);
      log('my location lat : ${_currentPosition!.latitude}\n'
          'my location lng : ${_currentPosition!.longitude}');
      myLocation = Marker(
          markerId: MarkerId('myLocation'),
          position:
          LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
      );
      destination = Marker(
          markerId: MarkerId('${widget.user.userName}'),
          infoWindow: InfoWindow(
            title: '${widget.user.userName}'
          ),
          position:
          LatLng(double.parse(widget.user.lat!), double.parse(widget.user.lng!)));
    });

    // Move camera to current location
    if (_mapController != null && _currentPosition != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLng(_currentPosition!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.fourthColor,
          ),
          body:  (param == null)?
          Center(child: CircularProgressIndicator(),):
          BlocProvider(create: (_){
            return UpdateGuideLocationBloc(useCase: UpdateGuideLocationUseCase(repository: LocationRepositoryImpl(
                remoteDataSource: LocationRemoteDataSourceWithDio(dio: Dio()))))..add(UpdateGuideLocation(param: param!));
          },child: BlocConsumer<UpdateGuideLocationBloc,UpdateGuideLocationState>(
            listener: (context,state){},
            builder: (context,state){
              return (state is UpdateGuideLocationLoading)?Center(child: CircularProgressIndicator(),):
              (state is UpdateGuideLocationSuccess)?Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(5.dm),
                    width: 450.w,
                    height: 700.h,
                    child: _currentPosition == null
                        ? const Center(child: CircularProgressIndicator())
                        : GoogleMap(
                      mapType: MapType.satellite,
                      initialCameraPosition: CameraPosition(
                        target: _currentPosition!,
                        zoom: 10.0,
                      ),
                      onMapCreated: (controller) {
                        _mapController = controller;
                      },
                      markers: {
                        myLocation,
                        destination,


                      },
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                    ),
                  ),
                  TextButton(
                      style: TextButton.styleFrom(
                          backgroundColor: AppColors.fourthColor,
                          fixedSize: Size(180.w, 30.h)
                      ),onPressed: (){
                    context.read<UpdateGuideLocationBloc>().add(UpdateGuideLocation(param: param!));
                  }, child: Text('تحديث الموقع'))
                ],
              ):
              (state is UpdateGuideLocationFailed)?Center(child: Text('${state.message}'),):
                  Center()
              ;
            },
          ),),

        ));
  }


}
