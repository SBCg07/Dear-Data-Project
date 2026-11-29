boolean isDay = true ;
color nightTime = color(0);
color dayTime = color(129, 222, 255);
color startColour, endColour, currentColour;
float amt = 0.0;
float speed = 0.01;


void setup()
{
  size(1500, 1000);
  background(dayTime);
}

void draw()
{
  if (amt < 1.0) {
    amt += speed;
    currentColour = lerpColor(startColour, endColour, amt);
  }
  
  stroke(15);
  fill(startColour);
  rect(50,50,50,50);
  
  fill(endColour);
  rect(300,50,50,50);

  println(currentColour);

  District forgeRoad = new District();
  forgeRoad.roadCreation();
}


void keyPressed() {
  if (key == 'Q' || key == 'q') {
    isDay = !isDay;
    println(isDay);

    if (currentColour == nightTime) {
      startColour = nightTime;
      endColour = dayTime;
      amt = 0.0;
    }

    if (currentColour == dayTime) {
      startColour = dayTime;
      endColour = nightTime;
      currentColour = lerpColor(nightTime, dayTime, amt);
      amt = 0.0;
    }
  }
}



//    isDay = !isDay;
//    do {
//      amt = 0;
//      amt += 0.001;
//    } while (amt < 1.0||isDay == false);
//  } else {
//    do {
//      currentColour = lerpColor(nightTime, dayTime, amt);

//      amt = 0;
//      amt += 0.001;
//    } while (amt < 1.0 || isDay == true);
//  }
//}


//if (isDay == true) {
//  do {
//    amt = 0.0;
//    amt += 0.01;
//  } while (amt < 1.0);
//} else {
//  do {
//    amt = 1.0;
//    amt -= 0.01;
//  } while (amt > 0.0);
