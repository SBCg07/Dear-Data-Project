class Building {
  int cols, rows, quantity, minBuildWidth, minBuildHeight, totalHeight, totalWidth;
  int winW, winH, gapX, gapY, marginX, floorGap;
  float roofHang;
  color wall, shade;
  color[] walls;
  int[] heightVariance;


  Building(int cols, int rows, color wall, int quantity) {
    minBuildWidth = 150 ;
    minBuildHeight = 100 ;

    winW = 50;
    winH = 50;
    gapX = 50;
    gapY = 70;
    floorGap = 50;
    marginX = gapX;

    this.cols = max(cols, 1);
    this.rows = max(rows, 2);
    totalHeight = floorGap + (this.rows*winH) + ((this.rows-1)*gapY) + 50;
    totalWidth = marginX + (this.cols*winW) + ((this.cols-1)*gapX) + marginX;

    walls = new color[quantity];
    heightVariance = new int[quantity];
    this.quantity = quantity;

    for (int w = 0; w < quantity; w++) {
      if (w == 0) {
        walls[0] = wall;
      } else {
        float shift = random(-25, 25);
        float r = constrain(red(wall)   + shift, 0, 255);
        float g = constrain(green(wall) + shift, 0, 255);
        float b = constrain(blue(wall)  + shift, 0, 255);
        walls[w] = color(r, g, b);
      }
    }

    shade = color(0, 0, 0);

    for (int v = 0; v < quantity; v++) {
      heightVariance[v] = int(random(30, 150));
    }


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
      rect((3*(totalWidth)/4-50)+(i*totalWidth), 815, 50, 60);

      for (int c = 0; c < cols; c++) {
        for (int r = 0; r < rows; r++) {
          fill(255, 217, 0);
          rect((i*totalWidth + marginX + c*(winW+gapX)), (875 - floorGap - winH - r*(winH+gapY)-(3*heightVariance[i]/4)), winW, winH);
        }
      }
    }
  }

  //for (int j = 0; j < cols; j++){
  //  fill(255, 217, 0);
  //  rect(0+(j*totalWidth)/4, , 50, 75):
  //}

  // Would need to then create a loop that maps windows onto the buildings based on the rows and distances them accordingly.

  //}
}
