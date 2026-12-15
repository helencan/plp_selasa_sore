
import 'package:flutter/material.dart';
import 'navbar.dart';
import 'webmain.dart';
import 'mobilemain.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const PortfolioPage(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const PortfolioPage(),
          settings: settings,
        );
    }
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  int _activeIndex = 0;

  void _changePage(int index) {
    setState(() {
      _activeIndex = index;
    });
  }

  // Kembali ke halaman Home dari halaman Blog
  void _backFromBlog() {
    setState(() {
      _activeIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 1000;
        final bool isBlogPage = _activeIndex == 2;
        final bool isContactPage = _activeIndex == 4 && !isMobile;

        return Scaffold(
          extendBodyBehindAppBar: isContactPage,

          appBar: isBlogPage
              ? null
              : NavBar(
            activeIndex: _activeIndex,
            onPageChanged: _changePage,
            isMobile: isMobile,
            transparent: isContactPage,
          ),

          drawer: MobileDrawer(
            onPageChanged: _changePage,
            isMobile: isMobile,
          ),

          body: isMobile
              ? MobileMain(
            activeIndex: _activeIndex,
            onBackFromBlog: _backFromBlog,
          )
              : WebMain(
            activeIndex: _activeIndex,
            onBackFromBlog: _backFromBlog,
          ),
        );
      },
    );
  }
}
