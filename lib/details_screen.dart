// ignore_for_file: must_be_immutable, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:space/planet_model.dart';

class DetailsScreen extends StatelessWidget {
  static const String routeName = "details_screen";
  TextStyle detailsStyle = TextStyle(
    fontFamily: "Space_Grotesk",
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );
  TextStyle titlesStyle = TextStyle(
    fontFamily: "Space_Grotesk",
    color: Colors.white,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Planet planet = ModalRoute.of(context)?.settings.arguments as Planet;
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
          appBar: AppBar(
            leadingWidth: 70,
            centerTitle: true,
            backgroundColor: Colors.transparent,
            leading: Container(
              margin: EdgeInsets.only(left: 12),
              child: BackButton(
                color: Colors.white,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0XFFEE403D),
                ),
              ),
            ),
            title: Text(
              planet.name,
              style: titlesStyle
            ),
          ),
          body: Container(
            padding: EdgeInsets.only(bottom: 22, left: 16, right: 16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 36,bottom: 8),
                    child: Text(
                      planet.title,
                      style: titlesStyle
                    ),
                  ),
                  Image.asset("assets/images/${planet.image}.png"),
                  Padding(
                    padding: EdgeInsets.only(top: 36,bottom: 4),
                    child: Text(
                      "About",
                      style: titlesStyle
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 4,bottom: 12),
                    child: Text(
                      planet.about,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        fontFamily: "Space_Grotesk",
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      planet.distanceFromEarth != null
                          ? "Distance from Sun (km):${planet.distanceFromEarth}"
                          : "Distance from Earth (km):${planet.distanceFromSun!}",
                      style: detailsStyle,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      "Length of Day (hours):${planet.lengthOfDay}",
                      style: detailsStyle,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      "Orbital Period (Earth years):${planet.orbitalPeriod}",
                      style: detailsStyle,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text("Radius (km):${planet.radius}", style: detailsStyle),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text("Mass (kg):${planet.mass}", style: detailsStyle),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text("Gravity (m/s²):${planet.gravity}", style: detailsStyle),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      "Surface Area (km²):${planet.surfaceArea}",
                      style: detailsStyle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
