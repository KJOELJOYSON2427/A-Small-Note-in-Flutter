
import 'package:cuperico/blocs/app_state.dart';
import 'package:cuperico/blocs/events/bloc_event.dart';
import 'package:cuperico/extension/stream.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/app_bloc.dart';

class Appblocview<T extends AppBlocs> extends StatelessWidget {
  const Appblocview({super.key});

  void startUpdatingBloc(BuildContext context){
    Stream.periodic(const Duration(seconds:10),
        (_)=>const LoadNextUrlEvent())
    .startWith(const LoadNextUrlEvent()).forEach((event){
      context.read<T>().add(event);
    });
  }
  @override
  Widget build(BuildContext context) {
    startUpdatingBloc(context);
    return Expanded(
      child: BlocBuilder<T,AppStates>(
          builder: (context, appState){
           if(appState.error != null){
             return const Text('An error occured. Try again in a moment!',
             );
           }else if(appState.data != null){
             return Image.memory(appState.data!,
             fit: BoxFit.fitHeight,
             );
           }else{
             return const Center(
                 child:
                 CircularProgressIndicator()
             );
           }
      }),
    );
  }
}
