// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:space/details_screen.dart';
import 'package:space/planet_model.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home_screen";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Planet> planets = [
    Planet(
      name: "Sun",
      title: "The Sun: Our Life Star",
      image: "sun",
      about:
          "The Sun is the star at the center of our solar system. It provides the energy that sustains life on Earth through its light and heat. Composed mostly of hydrogen and helium, it is a massive, glowing ball of gas undergoing nuclear fusion.",
      distanceFromEarth: "149600000",
      radius: "696340",
      mass: "1.989 × 10³⁰",
      gravity: "274",
      surfaceArea: "6.09 × 10¹²",
      orbitalPeriod: "~225 million years",
      lengthOfDay: "25–36 Earth days (varies by latitude)",
    ),
    Planet(
      name: "Mercury",
      title: "Mercury: The Swift Planet",
      image: "mercury",
      about:
          "Mercury is the smallest planet in our solar system and the closest to the Sun. It has a thin atmosphere and a surface covered in craters, similar to Earth's Moon. It has extreme temperature differences between day and night.",
      distanceFromSun: "57909227",
      lengthOfDay: "1407.6",
      orbitalPeriod: "0.24",
      radius: "2440",
      mass: "3.285 × 10²³",
      gravity: "3.7",
      surfaceArea: "7.48 × 10⁷",
    ),
    Planet(
      name: "Venus",
      title: "Venus: Earth’s Twin",
      image: "venus",
      about:
          "Venus is similar in size to Earth but has a thick, toxic atmosphere composed mainly of carbon dioxide. It is the hottest planet due to a runaway greenhouse effect and has clouds of sulfuric acid.",
      distanceFromSun: "108209475",
      lengthOfDay: "5832.5",
      orbitalPeriod: "0.62",
      radius: "6052",
      mass: "4.867 × 10²⁴",
      gravity: "8.87",
      surfaceArea: "4.60 × 10⁸",
    ),
    Planet(
      name: "Earth",
      title: "Earth: Our Blue Marble",
      image: "earth",
      about:
          "Earth is the only known planet in the universe that supports life. Its liquid water, breathable atmosphere, and magnetic field create ideal conditions for complex life.",
      distanceFromSun: "149598026",
      lengthOfDay: "23.93",
      orbitalPeriod: "1",
      radius: "6371",
      mass: "5.972 × 10²⁴",
      gravity: "9.81",
      surfaceArea: "5.10 × 10⁸",
    ),
    Planet(
      name: "Mars",
      title: "Mars: The Red Planet",
      image: "mars",
      about:
          "Mars, known as the Red Planet, has a thin atmosphere and is home to the largest volcano and canyon in the solar system. It’s a prime candidate for future human exploration.",
      distanceFromSun: "227943824",
      lengthOfDay: "24.62",
      orbitalPeriod: "1.88",
      radius: "3390",
      mass: "6.417 × 10²³",
      gravity: "3.71",
      surfaceArea: "1.44 × 10⁸",
    ),
    Planet(
      name: "Jupiter",
      title: "Jupiter: King of the Planets",
      image: "jupiter",
      about:
          "Jupiter is the largest planet in our solar system. It's a gas giant with a strong magnetic field and dozens of moons. The Great Red Spot is a massive storm that has lasted for centuries.",
      distanceFromSun: "778340821",
      lengthOfDay: "9.93",
      orbitalPeriod: "11.86",
      radius: "69911",
      mass: "1.898 × 10²⁷",
      gravity: "24.79",
      surfaceArea: "6.14 × 10¹⁰",
    ),
    Planet(
      name: "Saturn",
      title: "Saturn: The Ringed Giant",
      image: "saturn",
      about:
          "Saturn is a gas giant known for its stunning ring system made of ice and rock. It has over 80 moons, including Titan, which has a thick atmosphere.",
      distanceFromSun: "1426666422",
      lengthOfDay: "10.7",
      orbitalPeriod: "29.46",
      radius: "58232",
      mass: "5.683 × 10²⁶",
      gravity: "10.44",
      surfaceArea: "4.27 × 10¹⁰",
    ),
    Planet(
      name: "Uranus",
      title: "Uranus: The Sideways Planet",
      image: "uranus",
      about:
          "Uranus is an ice giant with a pale blue color due to methane in its atmosphere. It rotates on its side and has faint rings and over two dozen moons.",
      distanceFromSun: "2870658186",
      lengthOfDay: "17.24",
      orbitalPeriod: "84",
      radius: "25362",
      mass: "8.681 × 10²⁵",
      gravity: "8.69",
      surfaceArea: "8.115 × 10⁹",
    ),
    Planet(
      name: "Neptune",
      title: "Neptune: The Windy World",
      image: "neptune",
      about:
          "Neptune is a dark, cold, and windy ice giant. It's known for strong storms and its deep blue color, also caused by methane. It has 14 known moons.",
      distanceFromSun: "4498396441",
      lengthOfDay: "16.11",
      orbitalPeriod: "164.8",
      radius: "24622",
      mass: "1.024 × 10²⁶",
      gravity: "11.15",
      surfaceArea: "7.64 × 10⁹",
    ),
  ];
  int currentIndex = 0;
  PageController pageController = PageController();
  TextStyle textStyle = TextStyle(
    color: Colors.white,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Space_Grotesk',
  );
  bool firstPage = true;
  bool lastpage = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/Home.png"),
          fit: BoxFit.contain,
          alignment: Alignment.topCenter,
        ),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            padding: EdgeInsets.only(bottom: 22, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  alignment: AlignmentDirectional.center,
                  padding: EdgeInsets.only(bottom: 100),
                  child: Text("Explore", style: textStyle),
                ),
                Text("Which planet", style: textStyle),
                Text("would you like to explore?", style: textStyle),
                Container(
                  padding: EdgeInsets.only(top: 24),
                  height: 400,
                  child: PageView.builder(
                    controller: pageController,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      currentIndex = index;
                      return Image.asset(
                        "assets/images/${planets[currentIndex].image}.png",
                      );
                    },
                    itemCount: 10,
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Visibility(
                        visible: !firstPage,
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        child: IconButton(
                          onPressed: () {
                            if(currentIndex==1){
                              firstPage=true;
                            }
                            else if(currentIndex==8){
                              lastpage=false;
                            }
                            if (currentIndex > 0) {
                              currentIndex--;
                              pageController.animateToPage(
                                currentIndex,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                            setState(() {});
                          },
                          icon: Icon(Icons.arrow_back_rounded),
                          padding: EdgeInsets.all(16),
                          color: Colors.white,
                          style: IconButton.styleFrom(
                            backgroundColor: Color(0XFFEE403D),
                          ),
                        ),
                      ),
                      Spacer(),
                      Text(planets[currentIndex].name, style: textStyle),
                      Spacer(),
                      Visibility(
                        visible: !lastpage,
                        maintainSize: true,
                        maintainAnimation: true,
                        maintainState: true,
                        child: IconButton(
                          onPressed: () {
                            if(currentIndex==0){
                              firstPage=false;
                            }
                            else if(currentIndex==7){
                              lastpage=true;
                            }
                            if (currentIndex < 8) {
                              currentIndex++;
                              pageController.animateToPage(
                                currentIndex,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                            setState(() {});
                          },
                          icon: Icon(Icons.arrow_forward_rounded),
                          padding: EdgeInsets.all(16),
                          color: Colors.white,
                          style: IconButton.styleFrom(
                            backgroundColor: Color(0XFFEE403D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18, horizontal: 22),
                    backgroundColor: Color(0XFFEE403D),
                    alignment: AlignmentDirectional.centerStart,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      DetailsScreen.routeName,
                      arguments: planets[currentIndex],
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        "Explore ${planets[currentIndex].name}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
