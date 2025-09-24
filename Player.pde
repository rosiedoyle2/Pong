class Player {
  int xPosition; int yPosition;
  color paddleColour = (#ff5dc3);
  Player(int screen_y)
  {
  xPosition = SCREENX/2;
  yPosition = screen_y;
  }
  void move (int x)
  {
    if(x>SCREENX-PADDLEWIDTH) xPosition = SCREENX-PADDLEWIDTH;
    else xPosition=x;
  }
  void draw()
  {
    fill(paddleColour);
    noStroke();
    rect(xPosition, yPosition, PADDLEWIDTH, PADDLEHEIGHT);
    rect(aiTracker, MARGIN, PADDLEWIDTH, PADDLEHEIGHT);
  }
}
