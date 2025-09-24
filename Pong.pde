Player thePlayer;
Player AIPlayer;
Ball theBall;
float aiTracker;
void settings()
{
  size(SCREENX, SCREENY);
}
void setup()
{
  thePlayer = new Player(SCREENY-MARGIN-PADDLEHEIGHT);
  AIPlayer= new Player(MARGIN);
  theBall = new Ball();
  ellipseMode(RADIUS);
}
void draw()
{
  if (aiTracker+(PADDLEWIDTH/2)>theBall.x)
  {
    aiTracker = aiTracker - 2.3;
  }
  else if (aiTracker-(PADDLEWIDTH/2)<theBall.x)
  {
    aiTracker = aiTracker + 2.3;
  }
  background (#94d4ff);
  theBall.move();
  AIPlayer.move(int(aiTracker));
  thePlayer.move(mouseX);
  theBall.score();
  theBall.collide(thePlayer);
  theBall.collideComp(AIPlayer);
  theBall.draw();
  AIPlayer.draw();
  thePlayer.draw();
}
