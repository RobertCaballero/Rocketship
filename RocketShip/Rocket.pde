class Rocket {
  float rocketX;
  float rocketY;

  Rocket () {
    rocketX = 0 ;
    rocketY = 0;
  }

  void display () {
    fill (255);
    ellipse (rocketX+190, rocketY+210, 30, 70);
    triangle (rocketX+190, rocketY+160, rocketX+178, rocketY+190, rocketX+ 202, rocketY+190);

    fill (30);
    ellipse (rocketX+190, rocketY+195, 12, 12);

    fill (124);
    rect (rocketX+181, rocketY+ 238, 18, 8);

    fill (85);
    beginShape();
    stroke(85);
    vertex(rocketX+176, rocketY+ 220);
    vertex(rocketX+171, rocketY+ 212);
    vertex(rocketX+ 165, rocketY+ 210);
    vertex (rocketX+160, rocketY+ 215);
    vertex (rocketX+160, rocketY+ 220);
    vertex(rocketX+ 165, rocketY+ 240);
    vertex( rocketX+166, rocketY+ 230);
    vertex( rocketX+167, rocketY+ 225);
    vertex(rocketX+ 166, rocketY+ 220);
    vertex( rocketX+178, rocketY+230);
    endShape();

    fill (85);
    beginShape();
    stroke(85);
    vertex(rocketX+204, rocketY+ 220);
    vertex(rocketX+210, rocketY+ 212);
    vertex(rocketX+ 216, rocketY+ 210);
    vertex (rocketX+221, rocketY+215);
    vertex (rocketX+221, rocketY+ 220);
    vertex(rocketX+ 210, rocketY+ 240);
    vertex(rocketX+ 211, rocketY+ 230);
    vertex(rocketX+ 212, rocketY+ 225);
    vertex( rocketX+215, rocketY+ 220);
    vertex(rocketX+ 202, rocketY+ 230);
    endShape();

    fill (85);
    rect(rocketX+188, rocketY+ 220, 4, 27);

    if (mousePressed) { // Here I'm giving the funcion of pressing the mouse activating the rocket boost.
      noStroke();
      fill (211, 50, 21);
      ellipse( rocketX+190, rocketY+255, 15, 15);
      triangle( rocketX+190, rocketY+ 275, rocketX+ 183, rocketY+258, rocketX+197, rocketY+258);
      fill(240, 109, 44);
      ellipse( rocketX+190, rocketY+255, 10, 10);
      triangle (rocketX+190, rocketY+ 270, rocketX+ 185, rocketY+253, rocketX+195, rocketY+253);
      fill(240, 220, 44);
      ellipse( rocketX+190, rocketY+255, 5, 5);
      triangle (rocketX+190, rocketY+ 265, rocketX+ 187, rocketY+253, rocketX+192, rocketY+253);
    }
  }

  void onKeyPressed() { //This one was a bit difficult to get but it bassicaly mean that whenever the key is pressed, the rocket will move either -10 or +10 X depending on the key you pressed. 
  
    if (keyCode == LEFT-ARROW) {
      rocketX -= 10 ;
      println (height);
    } else if (keyCode == RIGHT-ARROW) {
      rocketX += 10;
    }
    if (keyCode == UP-ARROW) {
      rocketY -= 10;
    } else if (keyCode == DOWN-ARROW) {
      rocketY += 10;
    }
  }


  void stopRocket() {  // Whenever the rocket tries to leave the whole grid, it will be placed at the starting point. 

    if ( rocketX > width+-200) {
      rocketX = 0;
      rocketY = 0;
    } else if (rocketY > height+-200) {
      rocketY = 0;
      rocketX = 0;
    }
    if ( rocketX < -200) {
      rocketX = 0;
      rocketY = 0;
    } else if (rocketY < -200) {
      rocketY = 0;
      rocketX = 0;
    }
  }
}
