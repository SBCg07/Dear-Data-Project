class gameData {
  int toxicityScale;
  boolean gameWon ;
  int premadeNumber;
  int toxicityLocation;
  int personalPerformance;


  gameData (String tableToxicityScale, String tableGameWon, String tablePremadeNumber, String tablePersonalPerformance, String tableToxicityLocation) {

    premadeNumber = Integer.parseInt(tablePremadeNumber);
    gameWon = tableGameWon.equals("Win");

    // Stores Toxicity on a numeric scale
    if (tableToxicityScale.equals("Low-None")) {
      toxicityScale = 1;
    } else if (tableToxicityScale.equals("Apparent")) {
      toxicityScale = 2;
    } else if (tableToxicityScale.equals("Consistent")) {
      toxicityScale = 3;
    } else if (tableToxicityScale.equals("High")) {
      toxicityScale = 4;
    }

    // Stores my rated performance on a numeric scale too 
    if (tablePersonalPerformance.equals("Terrible")) {
      personalPerformance = 1;
    } else if (tablePersonalPerformance.equals("Poor")) {
      personalPerformance = 2;
    } else if (tablePersonalPerformance.equals("Mediocre")) {
      personalPerformance = 3;
    } else if (tablePersonalPerformance.equals("Good")) {
      personalPerformance = 4;
    } else if (tablePersonalPerformance.equals("Great")) {
      personalPerformance = 5;
    }
    
    // Stores the team of toxicity on a numeric scale too
     if (tableToxicityLocation.equals("Neither")) {
      toxicityLocation = 0;
    } else if (tableToxicityLocation.equals("Ally")) {
      toxicityLocation = 1;
    } else if (tableToxicityLocation.equals("Enemy")) {
      toxicityLocation = 2;
    } else if (tableToxicityLocation.equals("Both")) {
      toxicityLocation = 3;
    }
    
  }
}
