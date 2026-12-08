class Building {
  int cols, rows, quantity, minBuildWidth, minBuildHeight, totalHeight, totalWidth;
  int winW, winH, gapX, gapY, marginX, floorGap, wPosX, wPosY;
  float roofHang;
  color wall, shade;
  color[] walls;
  int[] heightVariance;
  boolean isLit;
  GameData[] slots;


  Building(int cols, int rows, color wall, int quantity, ArrayList<GameData> tabledData) {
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



    slots = new GameData[this.cols * this.rows * quantity];

    for (GameData g : tabledData) {
      int slotNumber;
      do {
        slotNumber = int(random(slots.length));
      } while (slots[slotNumber] != null);

      slots[slotNumber] = g;
    }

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


      // creating my windows and team support
      for (int c = 0; c < cols; c++) {
        for (int r = 0; r < rows; r++) {
          int slotNumber = i * cols * rows + r * cols + c;

          wPosX = i*totalWidth + marginX + c*(winW+gapX);
          wPosY = 875 - floorGap - winH - r*(winH+gapY)-(3*heightVariance[i]/4);

          if (slots[slotNumber] == null) {
            isLit = false;
            fill(124, 124, 124);
          } else if ((slots[slotNumber].gameWon == true && isDay == true) || (slots[slotNumber].gameWon == false && isDay == false)) {
            isLit = true;
            color litColour  = color(255, 217, 0);
            color darkColour = lerpColor(walls[i], shade, 0.3);


            if (slots[slotNumber].toxicityScale >= 2) {
              float n = noise(frameCount * 0.2, slotNumber);
              float amount = constrain(map(n, 0.3, 0.7, 0, 1), 0, 1);
              fill(lerpColor(darkColour, litColour, amount));
            } else {
              fill(litColour);
            }
          } else {
            isLit = false;
            fill(lerpColor(walls[i], shade, 0.3));
          }

          rect(wPosX, wPosY, winW, winH);
          fill(lerpColor(walls[i], shade, 0.5));
          rect(wPosX-1, wPosY+50, winW*1.05, winH*0.1);

          if (slots[slotNumber] != null && isLit ) {
            int flagW = 10;
            int flagH = 20;
            int flagX = wPosX + winW - 8;
            int flagY = wPosY + winH;

            if (slots[slotNumber] != null && isLit && slots[slotNumber].toxicityScale >= 4) {
              drawFire(wPosX, wPosY, slotNumber);
            }


            if (slots[slotNumber].toxicityLocation == 0  ) {
              fill(255, 255, 255);
              rect(flagX, flagY, flagW, flagH);
            } else if (slots[slotNumber].toxicityLocation == 1) {
              fill(0, 0, 255);
              rect(flagX, flagY, flagW, flagH);
            } else if (slots[slotNumber].toxicityLocation == 2) {
              fill(255, 0, 0);
              rect(flagX, flagY, flagW, flagH);
            } else if (slots[slotNumber].toxicityLocation == 3) {
              fill(255, 0, 255);
              rect(flagX, flagY, flagW, flagH);
            }
          }

          if (slots[slotNumber] != null && isLit && slots[slotNumber].toxicityScale >= 3) {
            drawShouting(wPosX, wPosY);
          }

          if (mouseX > wPosX && mouseX < wPosX + winW && mouseY > wPosY && mouseY < wPosY + winH && isLit) {
            noFill();
            stroke(255, 0, 0);
            strokeWeight(3);
            rect(wPosX, wPosY, winW, winH);
            noStroke();
            fill(255, 0, 0);
            textSize(50);
            text(slots[slotNumber].premadeNumber, wPosX+14, wPosY+40);
          }
        }
      }
    }
  }

  void drawShouting(int x, int y) {
    pushStyle();
    stroke(255, 0, 0);
    strokeWeight(3);

    for (int k = 0; k < 3; k++) {
      float lineY = y + 10 + k * 15;
      float len = random(8, 20);

      line(x - 6, lineY, x - 6 - len, lineY);
      line(x + winW + 6, lineY, x + winW + 6 + len, lineY);
    }

    popStyle();
  }

  void drawFire(int x, int y, int windowNumber) {
    image(flamePNG, x, y + winH - 60, winW, 60);
  }
}
