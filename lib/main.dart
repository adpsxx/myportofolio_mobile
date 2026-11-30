import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp(apiClient: ApiClient()));
}

class MyApp extends StatelessWidget {
  const MyApp({required this.apiClient, super.key});

  final ApiClient apiClient;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: apiClient),
        ChangeNotifierProvider(create: (_) => AuthState(apiClient)),
      ],
      child: MaterialApp(
        title: 'MyPortfolio',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF3F51B5),
            primary: const Color(0xFF3F51B5),
            primaryContainer: const Color(0xFFE8ECF9),
            onPrimaryContainer: const Color(0xFF303F9F),
            secondary: Colors.amber[700],
            surface: const Color(0xFFF9F9FC),
          ),
          scaffoldBackgroundColor: const Color(0xFFF9F9FC),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF3F51B5),
            foregroundColor: Colors.white,
          ),
          useMaterial3: true,
        ),
        home: MyHomePage(),
      ),
    );
  }
}
