class Meteor {

  float meteorSpeed = 1;
  float meteorY;
  float meteorSize;
  float meteorX;

  Meteor () {
    size (400, 400);
    meteorSpeed = random(2,3);
    meteorSize = random (50, 150);
    meteorY = random (1, 100);
    meteorX = random (width);
  }

  void display() {
    noStroke();
     fill(39,22,22);
    ellipse (meteorX+5, meteorY+10, meteorSize+20,meteorSize+20);
    fill (67, 37, 37);
    ellipse (meteorX, meteorY, meteorSize, meteorSize);
   
  }

  void move () { // Here I'm trying to move the meteors.
    meteorY = meteorY + meteorSpeed;
  }


  void stopMeteor () {  // Here I'm making the meteors return to y=0 with a random appearance on x between 150 and 300 whenever they go outside of the whole grid.
    if (meteorY > height+100) {
      meteorY = -95;
      meteorX = random(150, 300);
      meteorSize = random (50, 150);
    }
  }
 
}

      
