import 'package:dimensione_imagine/constants/app_constants.dart';
import 'package:dimensione_imagine/features/navigation/cubit/navigation_cubit.dart';
import 'package:dimensione_imagine/screens/About/about_screen.dart';
import 'package:dimensione_imagine/screens/Blog/blog_screen.dart';
import 'package:dimensione_imagine/screens/Careers/careers_screen.dart';
import 'package:dimensione_imagine/screens/Contact/contact_screen.dart';
import 'package:dimensione_imagine/screens/Locations/locations_screen.dart';
import 'package:dimensione_imagine/screens/Offers/offers_screen.dart';
import 'package:dimensione_imagine/screens/Products/product_screen.dart';
import 'package:dimensione_imagine/screens/Wholesale/wholesale_screen.dart';
import 'package:dimensione_imagine/screens/home/home_screen.dart';
import 'package:dimensione_imagine/screens/main/cubit/main_ui_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>(create: (_) => NavigationCubit()),
        BlocProvider<MainUiCubit>(create: (_) => MainUiCubit()),
      ],
      child: MainView(),
    );
  }
}

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  final List<Widget> pages = [
    HomeScreen(),
    AboutScreen(),
    ProductsScreen(),
    BlogScreen(),
    LocationsScreen(),
    OffersScreen(),
    CareersScreen(),
    WholesaleScreen(),
    ContactScreen(),
  ];

  bool _isDrawerOpen = false;

  void _closeDrawer() {
    if (!_isDrawerOpen) {
      return;
    }

    setState(() {
      _isDrawerOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final drawerWidth = MediaQuery.of(context).size.width * 1;
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        int currentIndex = 0;

        if (state is NavigationChanged) {
          currentIndex = state.index;
        }

        return Scaffold(
          appBar: AppBar(
            title: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Image.network(
                'https://www.dimensioneimmagineabbigliamento.it/images/logo-124.webp',
                color: Colors.black,
                height: 38,
                width: 114,
              ),
            ),

            actions: [
              BlocBuilder<MainUiCubit, MainUiCubitState>(
                builder: (context, state) {
                  return IconButton(
                    icon: Icon(
                      state.isDrawerOpen ? Icons.close : Icons.menu,
                      size: 34,
                    ),
                    onPressed: () {
                      context.read<MainUiCubit>().toggleDrawer();
                      _buildDrawer(context);
                    },
                  );
                },
              ),
            ],
          ),
          body: BlocBuilder<MainUiCubit, MainUiCubitState>(
            builder: (context, state) {
              return SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    pages[currentIndex],

                    // Background overlay
                    if (state.isDrawerOpen)
                      GestureDetector(
                        onTap: () => context.read<MainUiCubit>().closeDrawer(),
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: 0.5,
                          child: Container(color: Colors.black),
                        ),
                      ),

                    // Drawer
                    AnimatedOpacity(
                      opacity: !state.isDrawerOpen ? 0 : 1,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: _buildDrawer(context),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Material(
      elevation: 16,
      color:
          Theme.of(context).drawerTheme.backgroundColor ??
          Theme.of(context).canvasColor,
      child: Column(
        children: [
          /*  DrawerHeader(
            child: Center(child: Text('Menu', textAlign: TextAlign.center)),
          ), */
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Container(
                    height:
                        MediaQuery.of(context).size.height -
                        AppBar().preferredSize.height,
                    color: Colors.red,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 30),
                        _drawerItem(
                          context,
                          AppConstants.drawerHomeTitle,
                          AppConstants.drawerHomeIndex,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage1Title,
                          AppConstants.drawerPage1Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage2Title,
                          AppConstants.drawerPage2Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage3Title,
                          AppConstants.drawerPage3Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage4Title,
                          AppConstants.drawerPage4Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage5Title,
                          AppConstants.drawerPage5Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage6Title,
                          AppConstants.drawerPage6Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage7Title,
                          AppConstants.drawerPage7Index,
                        ),
                        _drawerItem(
                          context,
                          AppConstants.drawerPage8Title,
                          AppConstants.drawerPage8Index,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String title, int index) {
    return ListTile(
      title: Text(title, textAlign: TextAlign.center),
      onTap: () {
        context.read<NavigationCubit>().changePage(index);
        context.read<MainUiCubit>().toggleDrawer();
      },
    );
  }
}
