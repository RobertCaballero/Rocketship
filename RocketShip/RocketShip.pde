Planet myPlanet;
Star myStar;
Rocket myRocket;
Moon myMoon;
Meteor myMeteor;



void setup() {
  size (400, 400);
  background (0);
  noStroke();
  myPlanet = new Planet();
  myStar = new Star();
  myRocket = new Rocket ();
  myMoon = new Moon ();
  myMeteor = new Meteor();
}

void draw () {

  myStar.display();
  myMoon.display();
  myPlanet.display();
  myRocket.display();
  myMeteor.display();
  myMeteor.stopMeteor();
  myMeteor.move();
  myRocket.stopRocket();
}

void keyPressed() {

  myRocket.onKeyPressed(); //This one had to be placed aoutside of the draw function since it will just make it repeat over and over again, so the rocket will just head towards the direction of the key that I pressed. 
}
