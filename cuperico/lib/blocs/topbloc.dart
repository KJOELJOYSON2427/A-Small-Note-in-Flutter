import 'package:cuperico/blocs/app_bloc.dart';

class TopBloc extends AppBlocs{
  TopBloc(
    Duration? waitBeforeLoading,
      {
    required Iterable<String> urls

  }): super(
    waitBeforeLoading: waitBeforeLoading,
    urls: urls
  );

}