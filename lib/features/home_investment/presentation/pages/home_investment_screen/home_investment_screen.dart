part of 'home_investment_screen_imports.dart';

@RoutePage(name: "HomeInvestmentScreenRoute")
class HomeInvestmentScreen extends StatefulWidget {
  const HomeInvestmentScreen({super.key});

  @override
  State<HomeInvestmentScreen> createState() => _HomeInvestmentScreenState();
}

class _HomeInvestmentScreenState extends State<HomeInvestmentScreen> {
  final HomeInvestmentScreenController controller = HomeInvestmentScreenController();

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.red,);
  }
}
