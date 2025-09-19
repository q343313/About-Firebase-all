
import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/bloc/loginbloc/loginbloc.dart';
import 'package:allaboutfirebase/bloc/moodupdated/moodupdated_bloc.dart';
import 'package:allaboutfirebase/data/notification_data/notificatication_services.dart';
import 'package:allaboutfirebase/views/navigationsbarscreens/messegingscreens.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

GetIt getIt = GetIt.instance;
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  allinjections();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  FirebaseMessaging.onBackgroundMessage(firebasebackgroundmessage);
 await NotificationServices().setupInteractmessage();

  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    final payload = message.data;
    if (payload["next"] == "message") {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (context) => Messegingscreens(id: payload["id"].toString(),)),
      );
    }
  });


  runApp(MyApp());
}

@pragma('vm:entry-point')
Future<void>firebasebackgroundmessage(RemoteMessage message)async{
  await Firebase.initializeApp();
  print(message.notification!.title.toString());
  print(message.notification!.body.toString());
  print(message.data.toString());
  if(message.data["next"] == "message"){
    navigatorKey.currentState?.push(MaterialPageRoute(builder: (context)=>Messegingscreens(id: message.data["id"].toString())));
  }
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeCubit()),
          BlocProvider(create: (_)=>SignupBloc(getIt())),
          BlocProvider(create: (_)=>ImageBloc(getIt())),
          BlocProvider(create: (_)=>DefaultBloc(getIt())),
          BlocProvider(create: (_)=>LoginBloc(getIt())),
          BlocProvider(create: (_)=>MoodupdatedBloc(getIt()))
        ],
        child: BlocBuilder<ThemeCubit, ThemeStates>(
          builder: (context, state) {
            return ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              child: MaterialApp(
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                title: "firebase course",
                theme: state is LightThemeStates?AppThemes.lightthemedata:AppThemes.darkthemedata,
                onGenerateRoute: Routes.generateroute,
                initialRoute: RoutesNames.splashscreen,
              ),
            );
          },
        ));
  }

}

void allinjections(){
  getIt.registerLazySingleton<FirebaseAuthentications>(()=>FirebaseAuthentications());
  getIt.registerLazySingleton<ImageRepository>(()=>ImageRepository());
}