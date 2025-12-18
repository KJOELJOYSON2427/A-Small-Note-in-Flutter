import 'package:bloc/bloc.dart';
import 'package:cuperico/apis/login_api.dart';
import 'package:cuperico/apis/notes.dart';
import 'package:cuperico/bloc/actions.dart';
import 'package:cuperico/bloc/app_state.dart';
import 'package:cuperico/models.dart';

class AppBloc extends Bloc<AppAction,AppState>{
  final LoginApiProtocol loginApi;
  final NotesApiProtocol noteApi;

   AppBloc({required this.loginApi,
    required this.noteApi}) : super(const AppState.empty()){
     on<LoginAction>(
         (event, emit) async{
           emit(
             const AppState(
                 isLoading: true,
                 loginErrors: null,
                 loginHandle: null,
                 fetchedNotes: null)
           );

               final loginHandle =await loginApi.login(
                 email: event.email,
                 password: event.password,
               );

               emit(
                  AppState(
                      isLoading: false,
                      loginErrors: loginHandle == null ? LoginErrors.invalidHandle :null,
                      loginHandle: loginHandle,
                      fetchedNotes: null)
               );
         }
     );

     on<LoadNotesAction>((event,emit) async{
       emit(
            AppState(
               isLoading: true,
               loginErrors: null,
               loginHandle: state.loginHandle,
               fetchedNotes: null)
       );
       final loginHandle =state.loginHandle;
       if(loginHandle != const LoginHandle.fooBar()){
         emit(
             AppState(
                 isLoading: true,
                 loginErrors: LoginErrors.invalidHandle,
                 loginHandle: loginHandle,
                 fetchedNotes: null)
         );
         return;
       }
       final notes =await noteApi.getNotes(loginHandle: loginHandle!);
       emit(
           AppState(
               isLoading: false,
               loginErrors:null,
               loginHandle: loginHandle,
               fetchedNotes: notes)
       );

     });
   }


}