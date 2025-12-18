import 'package:cuperico/blocs/app_bloc.dart';

class BottomBloc extends AppBlocs{
  BottomBloc(
      Duration? waitBeforeLoading,
      {
        required Iterable<String> urls

      }): super(
      waitBeforeLoading: waitBeforeLoading,
      urls: urls
  );

}