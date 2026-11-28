class District {
  
    void roadCreation() {
      noStroke();
      fill(100);
      rect(0, 900, 1500, 100);
      fill(180);
      rect(0, 875, 1500, 25);
      
      for (int i=0; i<8; i++){
        fill(#FFEE67);
        rect(0+(i*200), 950, 100, 10);
      }
      
    }
  
}
