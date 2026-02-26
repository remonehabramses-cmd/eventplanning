import 'package:event_planning/tabs/favourite_tab/favourite_tab.dart';
import 'package:event_planning/tabs/home_tab/add_event/add_event_screen.dart';
import 'package:event_planning/tabs/home_tab/home_tab.dart';
import 'package:event_planning/tabs/map_tab/map_tab.dart';
import 'package:event_planning/tabs/profile_tab/profile_tab.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  static const String routename = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  List<Widget>tabs=[
    HomeTab(),
    MapTab(),
    FavouriteTab(),
    ProfileTab()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: AppColors.transaprentColor
        ),
        child: BottomAppBar(
          color: Theme.of(context).primaryColor,
          shape: CircularNotchedRectangle(),
          notchMargin: 8,
          //padding: EdgeInsets.zero,
          child: BottomNavigationBar(
            currentIndex: selectedIndex,
              onTap: (index){
              selectedIndex=index;
              setState(() {

              });
              },
              items: [

                builtBottomNavItems(iconName:AssetsManager.iconHome , label: AppLocalizations.of(context)!.home , index: 0,iconSelectedName: AssetsManager.iconHomeSelected),
                builtBottomNavItems(iconName:AssetsManager.iconMap, label: AppLocalizations.of(context)!.maps,index: 1,iconSelectedName: AssetsManager.iconMapSelected),
                builtBottomNavItems(iconName:AssetsManager.iconFavourite , label: AppLocalizations.of(context)!.favourite,index: 2,iconSelectedName: AssetsManager.iconFavouriteSelected),
                builtBottomNavItems(iconName:AssetsManager.iconProfile , label: AppLocalizations.of(context)!.profile,index: 3,iconSelectedName: AssetsManager.iconProfileSelected),

              ]),
        ),

      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
       Navigator.of(context).pushNamed(AddEventScreen.routename);
      },
      child: Icon(Icons.add,color: AppColors.whiteColor,size: 35,),),
      floatingActionButtonLocation:FloatingActionButtonLocation.centerDocked ,

      body: tabs[selectedIndex],
    );
  }

  BottomNavigationBarItem builtBottomNavItems({required int index,
    required String iconSelectedName,
    required String iconName,
    required String label})
  {
    return BottomNavigationBarItem(
        icon: ImageIcon(AssetImage(selectedIndex==index ?iconSelectedName : iconName)),
    label:label
    );

  }
}
