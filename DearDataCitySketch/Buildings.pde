boolean isDay = true ;
color nightTime = color(0);
color dayTime = color(129, 222, 255);
color startColour, endColour, currentColour;
float amt = 0.0;
float speed = 0.01;
String[] loadData;
int i;
ArrayList<GameData> gameObjects = new ArrayList <GameData>();


District forgeRoad = new District();
Building terribleDis1 = new Building(3, 5, color(178, 90, 47), 4);


void setup()
{
  size(1500, 1000);
  background(dayTime);
  startColour = endColour = currentColour = dayTime;

  loadData = loadStrings ("gameData.csv");
  String [] dataItems = split (loadData[i], ",");
  String tableToxicityScale = dataItems[0];
  String tableGameWon = dataItems[1];
  String tablePremadeNumber = dataItems[2];
  String tableToxicityLocation = dataItems[3];
  String tablePersonalPerformance = dataItems[4];

  GameData gameDataItems = new GameData(tableToxicityScale, tableGameWon, tablePremadeNumber, tableToxicityLocation, tablePersonalPerformance);
  
 
 
}

void draw()
{

  if (amt < 1.0) {
    amt += speed;
    currentColour = lerpColor(startColour, endColour, amt);
  }

  background(currentColour);

  terribleDis1.draw();

  forgeRoad.roadCreation();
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
