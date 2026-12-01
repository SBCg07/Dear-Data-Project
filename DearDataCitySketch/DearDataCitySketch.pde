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
  startColour = endColour = currentColour = dayTime;
}

void draw()
{

  if (amt < 1.0) {
    amt += speed;
    currentColour = lerpColor(startColour, endColour, amt);
  }
 

  background(currentColour);

  District forgeTerribleDistrict = new District();
  forgeTerribleDistrict.createDistrictTerrible();

  District forgeRoad = new District();
  forgeRoad.roadCreation();
  
    rect(50, 50, 50, 75);
}


void keyPressed() {
  if (key == 'Q' || key == 'q') {
    isDay = !isDay;
    println(isDay);

    if (isDay) {
      startColour = nightTime;
      endColour = dayTime;
      amt = 0.0;
    }

    if (!isDay) {
      startColour = dayTime;
      endColour = nightTime;
      amt = 0.0;
    }
  }
}
