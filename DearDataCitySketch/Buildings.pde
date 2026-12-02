class Building {
  int cols, rows, quantity, minBuildWidth, minBuildHeight, totalHeight, totalWidth;
  int heightVariance1, heightVariance2, heightVariance3;
  float roofHang;
  color wall, wall1, wall2, wall3, shade;
  color[] walls;
  int[] heightVariance;


  Building(int cols, int rows, color wall, int quantity) {
    minBuildWidth = 90 ;
    minBuildHeight = 200 ;
    this.cols = max(cols, 1);
    this.rows = max(rows, 2);
    totalHeight = rows * minBuildHeight;
    totalWidth = cols * minBuildWidth;

    walls = new color[quantity];
    heightVariance = new int[quantity];
    this.quantity = quantity;

    walls[0] = wall;
    for (int w = 0; w < quantity; w++) {
      walls[w] = lerpColor(walls[w-1], color(random(175, 247), random(76, 107), random(42, 60)), (0.6));
    }

    //wall2 = lerpColor(wall1, color(random(175, 247), random(76, 107), random(42, 60)), (0.6));
    //wall3 = lerpColor(wall2, color(random(175, 247), random(76, 107), random(42, 60)), (0.6));
    shade = color(0, 0, 0);

    for (int v = 0; v < quantity; v++) {
      heightVariance[v-1] = int(random(30, 150));
    }

    //heightVariance1 = int(random(30, 100));
    //heightVariance2 = int(random(40, 125));
    //heightVariance3 = int(random(50, 150));

    roofHang = -((totalWidth*1.05) - (totalWidth))/2;
  }

  //void createWindows() {

  //}

  void draw() {
    for (int i = 0; i < quantity; i++) {
      noStroke();
      fill(walls[i]);
      rect(0+(i*totalWidth), (875-totalHeight-heightVariance[i]), totalWidth, totalHeight+heightVariance[i]);
      fill(lerpColor(walls[i], shade, 0.2));
      rect(roofHang+(i*totalWidth), (875-totalHeight-heightVariance[i]), (totalWidth)*1.05, (totalHeight+heightVariance[i])*0.05);
      fill(lerpColor(walls[i], shade, 0.5));
      rect((3*(totalWidth)/4-50)+(i*totalWidth), 810, 50, 65);
    }

    //for (int i = 0; i < quantity; i++) {
    //  noStroke();
    //  if (i == 0) {
    //    fill(wall1);
    //    rect(0+(i*totalWidth), (875-totalHeight-heightVariance1), totalWidth, totalHeight+heightVariance1);
    //    fill(lerpColor(wall1, shade, 0.2));
    //    rect(roofHang, (875-totalHeight-heightVariance1), (totalWidth)*1.05, (totalHeight+heightVariance1)*0.05);
    //    fill(lerpColor(wall1, shade, 0.5));
    //    rect((3*(totalWidth)/4-50)+(i*totalWidth), 810, 50, 65);
    //  } else if (i == 1) {
    //    fill(wall2);
    //    rect(0+(i*totalWidth), (875-totalHeight-heightVariance2), totalWidth, totalHeight+heightVariance2);
    //    fill(lerpColor(wall2, shade, 0.2));
    //    rect(roofHang+(i*totalWidth), (875-totalHeight-heightVariance2), (totalWidth)*1.05, (totalHeight+heightVariance2)*0.05);
    //    fill(lerpColor(wall1, shade, 0.5));
    //    rect((3*(totalWidth)/4-50)+(i*totalWidth), 810, 50, 65);
    //  } else if (i == 2) {
    //    fill(wall3);
    //    rect(0+(i*totalWidth), (875-totalHeight-heightVariance3), totalWidth, totalHeight+heightVariance3);
    //    fill(lerpColor(wall3, shade, 0.2));
    //    rect(roofHang+(i*totalWidth), (875-totalHeight-heightVariance3), (totalWidth)*1.05, (totalHeight+heightVariance3)*0.05);
    //    fill(lerpColor(wall1, shade, 0.5));
    //    rect((3*(totalWidth)/4-50)+(i*totalWidth), 810, 50, 65);
    //}
  }

  //for (int j = 0; j < cols; j++){
  //  fill(255, 217, 0);
  //  rect(0+(j*totalWidth)/4, , 50, 75):
  //}

  // Would need to then create a loop that maps windows onto the buildings based on the rows and distances them accordingly.

  //}
}
