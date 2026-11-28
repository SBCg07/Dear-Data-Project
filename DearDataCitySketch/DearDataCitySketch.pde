boolean isDay = true ;




void setup()
{
  size(1500, 1000);
  background(255, 255, 255);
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
    background(129, 222, 255, 0);
  } else {
    background(0, 0, 0, 0);
  }
}


if (isDay == true) {
  for (int i=0; i<10; i++) {
    background(129, 222, 255, 0+i
  }
