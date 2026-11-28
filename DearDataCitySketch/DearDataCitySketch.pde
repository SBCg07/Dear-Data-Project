int starSize, starColour[], intensity;

void setup()
{
  size(1200, 800);
  background(0);

  starColour = new int[5];
  starColour[0] = 44;
  starColour[1] = 64;
  starColour[2] = 54;
  starColour[3] = 100;
  starColour[4] = 89;
}

void draw()
{
  fill(starColour[1], starColour[2], starColour[3]);
  for (int j=0; j<9; j++)
  {
    circle(random(40) + j*100, 50*j, 50*j);
  }
}
