boolean isDay = true ;
color nightTime = color(0);
color dayTime = color(129, 222, 255);



void setup()
{
  size(1500, 1000);
  background(dayTime);
}

void draw()
{
  District forgeRoad = new District();
  forgeRoad.roadCreation();
}


void keyPressed() {
  if (key == 'Q' || key == 'q') {
    isDay = !isDay;
  }

  if (isDay == true) {
    lerpColor(nightTime, dayTime, 0.5);
  } else {
    lerpColor(dayTime, nightTime, 0.5);
    
    // for tomorrow, figure out how to transition the colour when going from Night to day
    
  }
}

