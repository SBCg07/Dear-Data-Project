boolean isDay = true ;
color nightTime = color(0);
color dayTime = color(129, 222, 255);
color startColour, endColour, currentColour;
color[] districtColours;
float amt = 0.0;
float speed = 0.01;
String[] loadData;
int i;
int currentDistrict = 0;
ArrayList<GameData> gameObjects = new ArrayList <GameData>();
ArrayList<GameData> terribleRooms = new ArrayList<GameData>();
ArrayList<GameData> poorRooms = new ArrayList<GameData>();
ArrayList<GameData> mediocreRooms = new ArrayList<GameData>();
ArrayList<GameData> goodRooms = new ArrayList<GameData>();
ArrayList<GameData> greatRooms = new ArrayList<GameData>();
ArrayList<Building> districtSelect = new ArrayList<Building>();
PImage flamePNG; 

District forgeRoad = new District();
Building terribleDis;
Building poorDis;
Building mediocreDis;
Building goodDis;
Building greatDis;

void setup()
{

  size(1500, 1000);
  
  flamePNG = loadImage("fire.png");
  
  loadData = loadStrings("gameData.csv");

  for (int r = 0; r < loadData.length; r++) {
    String[] items = split(loadData[r], ",");
    gameObjects.add(new GameData(items[0], items[1], items[2], items[3], items[4]));
  }

  for (GameData g : gameObjects) {
    if (g.personalPerformance == 1) {
      terribleRooms.add(g);
    } else if (g.personalPerformance == 2) {
      poorRooms.add(g);
    } else if (g.personalPerformance == 3) {
      mediocreRooms.add(g);
    } else if (g.personalPerformance == 4) {
      goodRooms.add(g);
    } else if (g.personalPerformance == 5) {
      greatRooms.add(g);
    }
  }

  println(terribleRooms.size(), poorRooms.size(), mediocreRooms.size(),
    goodRooms.size(), greatRooms.size());

  terribleDis = new Building(3, 3, color(178, 90, 47), 3, terribleRooms);
  poorDis = new Building(2, 3, color(227, 171, 57), 4, poorRooms);
  mediocreDis = new Building(4, 4, color(255, 246, 142), 2, mediocreRooms);
  goodDis = new Building(2, 5, color(73, 234, 139), 5, goodRooms);
  greatDis = new Building(5, 5, color(100, 242, 239), 2, greatRooms);

  districtSelect.add(terribleDis);
  districtSelect.add(poorDis);
  districtSelect.add(mediocreDis);
  districtSelect.add(goodDis);
  districtSelect.add(greatDis);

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

  districtSelect.get(currentDistrict).draw();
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

  if (key == '1') {
    currentDistrict = 0;
  }

  if (key == '2') {
    currentDistrict = 1;
  }

  if (key == '3') {
    currentDistrict = 2;
  }

  if (key == '4') {
    currentDistrict = 3;
  }

  if (key == '5') {
    currentDistrict = 4;
  }
}
