import 'dart:async';

import 'package:drinks_menue_animation/models/drink_model.dart';
import 'package:flutter/material.dart';

class BottleCard extends StatefulWidget {
  const BottleCard({super.key, required this.drinkModel});
  final DrinkModel drinkModel;
  @override
  State<BottleCard> createState() => _BottleCardState();
}

class _BottleCardState extends State<BottleCard> {
  bool change = false;
  bool logo = false;
  bool widgets = false;
  bool text = false;
  bool bottle = false;
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        if (logo) {
          setState(() {
            change = !change;
            bottle = false;
            text = false;
          });
          Timer(Duration(milliseconds: 400), () {
            setState(() {
              logo = false;
            });
          });
          Timer(Duration(milliseconds: 250), () {
            setState(() {
              widgets = !widgets;
            });
          });
        } else {
          setState(() {
            logo = true;
            bottle = true;
          });
          Timer(Duration(milliseconds: 250), () {
            setState(() {
              change = !change;
            });
          });
          Timer(Duration(milliseconds: 500), () {
            setState(() {
              widgets = !widgets;
              text = true;
            });
          });
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 45),
        child: Stack(
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              height: 150,
              width: change ? width * .9 : 150,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: change ? widget.drinkModel.color : Colors.black,
                border: Border.all(
                  color: change ? widget.drinkModel.color : Colors.black,
                ),
                borderRadius: BorderRadius.circular(change ? 20 : 120),
              ),
              child: widgets
                  ? Container()
                  : AnimatedScale(
                      scale: logo ? 0 : 1,
                      duration: Duration(milliseconds: 250),
                      child: Image.asset(
                        widget.drinkModel.logo,
                        fit: BoxFit.contain,
                      ),
                    ),
            ),
            AnimatedPositioned(
              right: 20,
              duration: Duration(milliseconds: 500),
              child: SizedBox(
                height: 100,
                child: AnimatedScale(
                  scale: bottle ? 2 : 0,
                  duration: Duration(milliseconds: 250),
                  child: Image.asset(
                    widget.drinkModel.bottle,
                    height: 150,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            text
                ? Padding(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.drinkModel.title,
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        SizedBox(
                          width: width * .5,
                          child: Text(
                            widget.drinkModel.content,

                            style: TextStyle(
                              fontStyle: FontStyle.italic,

                              color: Colors.white,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
