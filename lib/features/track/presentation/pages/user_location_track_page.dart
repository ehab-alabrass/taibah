import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taibah/core/params/location_param.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/track/data/data_sources/remote/location_remote_data_source.dart';
import 'package:taibah/features/track/data/repositories/location_repository_impl.dart';
import 'package:taibah/features/track/domain/use_cases/update_user_location_use_case.dart';
import 'package:taibah/features/track/presentation/manager/blocs/update_user_location/update_user_location_bloc.dart';


import '../../domain/use_cases/get_guide_location_use_case.dart';
import '../manager/blocs/get_guide_location/get_guide_location_bloc.dart';
class UserLocationTrackPage extends StatefulWidget {


  @override
  State<UserLocationTrackPage> createState() => UserLocationTrackPageState();
}

class UserLocationTrackPageState extends State<UserLocationTrackPage> {
  LocationParam? param  ;
  GoogleMapController? _mapController;
  late Marker myLocation;
  // late Marker destination;
  LatLng? _currentPosition;
  // LatLng? _destinationPosition;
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
    LocationData locationData = await _location.getLocation();
    param = LocationParam.setParam(locationData.longitude.toString(), locationData.latitude.toString());
    setState(() {
      _currentPosition =
          LatLng(locationData.latitude!, locationData.longitude!);


      // _destinationPosition =
      //     LatLng(locationData.latitude!, locationData.longitude! + 0.01);
      log('my location lat : ${_currentPosition!.latitude}\n'
          'my location lng : ${_currentPosition!.longitude}');
      myLocation = Marker(
          markerId: const MarkerId('myLocation'),
          position:
          LatLng(_currentPosition!.latitude, _currentPosition!.longitude));

      // destination = Marker(
      //     markerId: const MarkerId('guide'),
      //     infoWindow: const InfoWindow(title: 'guide'),
      //     position: LatLng(double.parse(widget.guide.data!.lat!),
      //         double.parse(widget.guide.data!.lng!)));
    });

    // Move camera to current location
    if (_mapController != null && _currentPosition != null) {

      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
            CameraPosition(
                zoom: 15.5,
                target: LatLng(_currentPosition!.latitude,
                    _currentPosition!.longitude))
        ),
      );
    }
    _location.onLocationChanged.listen((LocationData newLocation){
      if (_mapController != null && _currentPosition != null) {
        _mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
              CameraPosition(
                  zoom: 15.5,
                  target: LatLng(newLocation.latitude!,
                      newLocation.longitude!))
          ),
        );
      }
      setState(() {
        locationData = newLocation;
      });
    });
    log('get location done');

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('تتبع موقع المرشد',style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 20.sp
          ),),
          centerTitle: true,
          backgroundColor: AppColors.fourthColor,
        ),
        body: (param == null)?
        Center(child: CircularProgressIndicator(),):
        BlocProvider(create: (_){
          return UpdateUserLocationBloc(useCase: UpdateUserLocationUseCase(repository:
          LocationRepositoryImpl(remoteDataSource: LocationRemoteDataSourceWithDio(dio: Dio()))))..add(UpdateUserLocation(param:
          param!
          ));
        }

          ,
          child: BlocConsumer<UpdateUserLocationBloc,UpdateUserLocationState>(
            listener: (context,updateState){},
            builder: (context,updateState){
              return (updateState is UpdateUserLocationLoading)?
              Center(child: CircularProgressIndicator(),):
              (updateState is UpdateUserLocationSuccess)?
              BlocProvider(create: (_) {
                return GetGuideLocationBloc(
                    useCase: GetGuideLocationUseCase(
                        repository: LocationRepositoryImpl(
                            remoteDataSource:
                            LocationRemoteDataSourceWithDio(dio: Dio()))))..add(GetGuideLocation());
              },
                child: BlocConsumer<GetGuideLocationBloc,GetGuideLocationState>(
                  listener: (context,state){

                  },
                  builder: (context,state){
                    return (state is GetGuideLocationLoading)?Center(child: CircularProgressIndicator(),):
                    (state is GetGuideLocationSuccess)?
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(5.dm),
                          width: 450.w,
                          height: 650.h,
                          child: _currentPosition == null
                              ? const Center(child: CircularProgressIndicator())
                              : GoogleMap(
                            mapType: MapType.hybrid,
                            initialCameraPosition: CameraPosition(
                              target: _currentPosition!,
                              zoom: 15.5,
                            ),
                            onTap: (value){
                              log('on tap latitude : ${value.latitude}\n'
                                  'on tap longitude : ${value.longitude}');
                            },
                            onMapCreated: (controller) {
                              _mapController = controller;
                            },
                            markers: {
                              myLocation,
                              Marker(
                                  markerId: const MarkerId('guide'),
                                  infoWindow: const InfoWindow(title: 'guide'),
                                  position: LatLng(double.parse(state.entity.data!.lat!),
                                      double.parse(state.entity.data!.lng!)))
// destination,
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
                          context.read<UpdateUserLocationBloc>().add(UpdateUserLocation(param: param!));
                        }, child: Text('تحديث الموقع'))


                      ],)  :
                    Center();


                  },

                ),):
              Center();
            },
          ),
        )
    );
  }


}


//Future<void> _refreshLocation() async {
  //   setState(() {
  //     _destinationPosition = LatLng(_destinationPosition!.latitude,
  //         _destinationPosition!.longitude + 0.01);
  //     destination = Marker(
  //         markerId: MarkerId('destination'),
  //         position: LatLng(
  //             _destinationPosition!.latitude, _destinationPosition!.longitude));
  //   });
  // }

  // polylines: {
  //   Polyline(polylineId: PolylineId('route'), points: polyPoints)
  // },



