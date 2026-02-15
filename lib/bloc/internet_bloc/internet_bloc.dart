import 'dart:async';
import 'package:bloc_cubit_app/bloc/internet_bloc/internet_event.dart';
import 'package:bloc_cubit_app/bloc/internet_bloc/internet_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InternetBloc extends Bloc<InternetEvent , InternetState> {

  Connectivity _connectivity = Connectivity();
  StreamSubscription? ConnectivitySubscription;
   
  InternetBloc() : super(InternetInitialState()){
    on<InternetLostEvent>((event, emit) => emit(InternetLostState()));
    on<InternetGainedEvent>((event, emit) => emit(InternetGainedState()));

   ConnectivitySubscription = _connectivity.onConnectivityChanged.listen((result){
      if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
        add(InternetGainedEvent());
      } else {
        add(InternetLostEvent());
      }
    });

    @override
    Future<void> close(){
      ConnectivitySubscription?.cancel();
      return super.close();
    }
  }
}