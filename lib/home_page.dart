import 'package:drinks_menue_animation/constants/images.dart';
import 'package:drinks_menue_animation/models/drink_model.dart';
import 'package:drinks_menue_animation/widgets/bottle_card.dart';
import 'package:flutter/material.dart';

class DrinksHome extends StatelessWidget {
  const DrinksHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

       
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffF0F0F0), Color(0xffD9D9D9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),

                  const Text(
                    "Egyptian Drinks 🇪🇬",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    textAlign: TextAlign.center,
                    "boycotte other brands to help our brothers\nin palestine.",
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[800],
                      fontSize: 19,
                    ),
                  ),

                  BottleCard(
                    drinkModel: DrinkModel(
                      color: const Color(0xff1B9C46),
                      logo: Assets.imagesVColaLogo,
                      bottle: Assets.imagesVCola,
                      title: 'V Cola',
                      content:
                          'V Cola is a refreshing Egyptian soft drink with a unique taste.',
                    ),
                  ),

                  BottleCard(
                    drinkModel: DrinkModel(
                      color: const Color(0xffD17B00),
                      logo: Assets.imagesBigColaLogo,
                      bottle: Assets.imagesBigCola,
                      title: 'Big Cola',
                      content:
                          'Big Cola delivers strong flavor and bold carbonation.',
                    ),
                  ),

                  BottleCard(
                    drinkModel: DrinkModel(
                      color: Colors.redAccent,
                      logo: Assets.imagesJuhinaLogo,
                      bottle: Assets.imagesJuhina,
                      title: 'Juhayna Juice',
                      content:
                          'Juhayna is a classic Egyptian juice brand known for quality.',
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
