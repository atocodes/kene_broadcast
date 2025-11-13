import 'package:ato_designs/core/common/services/shared_preference_services.dart';
import 'package:ato_designs/core/services/bloc_providers_service.dart';
import 'package:ato_designs/feature/social_media/presentation/screens/ato_designs_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferenceServices.init();
  runApp(
    MultiBlocProvider(providers: blocProvidersInit(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData.dark(),
        home: AtoDesignsScreen(),
      ),
    );
  }
}
