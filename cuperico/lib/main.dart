

import 'package:cuperico/views/homePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models.dart';
void main() {
  runApp(const MyApp());

}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  Homepage()
    );
  }
}














//
//
//
//
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context)=> AppBloc(
//           loginApi: LoginApi(),
//         noteApi: NotesApi()
//
//       ) ,
//       child: Scaffold(
//         appBar: AppBar(
//           title:  const Text(homePage),
//         ),
//         body: BlocConsumer<AppBloc,AppState>(
//             builder: (context,appState){
//               final notes =appState.fetchedNotes;
//               if(notes==null){
//                 return LoginView(onLoginTapped: (email, password){
//                   context.read<AppBloc>().add(
//                     LoginAction(
//                         email: email,
//                         password: password)
//                   );
//                 });
//               }else{
//                 return notes.toListView();
//               }
//
//             },
//             listener: (context, appState){
//               if(appState.isLoading){
//                 LoadingScreen.instance().show(
//                     context: context,
//                     text: pleaseWait);
//               }else{
//                 LoadingScreen.instance().hide();
//               }
//               final loginError =appState.loginErrors;
//               if(loginError != null){
//                 showGenericDialog(
//                     context: context,
//                     title: loginErrorDialogTitle,
//                     content: loginErrorDialogContent,
//                     optionBuilder: ()=>{
//                       ok :true
//                     });
//               }
//
//               if(
//               appState.isLoading == false
//               && appState.loginErrors == null &&
//                   appState.loginHandle == const LoginHandle.fooBar()
//               && appState.fetchedNotes == null
//               ){
//                 context.read<AppBloc>().add(const LoadNotesAction());
//               }
//             }), // Corrected: 'Container()' instead of 'container()'
//       ),
//     );
//   }
// }
//
//
//
