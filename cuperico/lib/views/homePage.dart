import 'package:cuperico/blocs/bottomBloc.dart';
import 'package:cuperico/blocs/topbloc.dart';
import 'package:cuperico/constants.dart';
import 'package:cuperico/views/AppBlocView.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: MultiBlocProvider(
            providers: [
              BlocProvider<TopBloc>(create:
              (_)=>TopBloc(
                  const Duration(seconds: 3),
                  urls: images)
              ),
              BlocProvider<BottomBloc>(create:
                  (_)=>BottomBloc( const Duration(seconds: 3),
                      urls: images)
              )
            ],
            child: const Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Appblocview<TopBloc>(),
                Appblocview<BottomBloc>()
              ],
            )
        ),

      ),
    );
  }
}
