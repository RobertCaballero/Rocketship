class Moon {

  void display () {

    fill(185); // The moon
    ellipse (200, 400, 460, 240);
    fill (255, 65);
    noStroke();
    ellipse (200, 400, 510, 270);
    fill (183, 20);
    noStroke();
    ellipse (200, 400, 530, 310);
    fill (90, 65);
    noStroke();
    ellipse (200, 400, 560, 340);

    fill(60);
    noStroke();// Dark spots on the moon
    ellipse (310, 385, 60, 60);
    ellipse (340, 375, 30, 30);
    ellipse (290, 360, 40, 40);
    ellipse (276, 377, 28, 28);
    ellipse (370, 385, 15, 15);
    ellipse (10, 390, 30, 30);
    ellipse (130, 350, 60, 60);
    ellipse(165, 350, 30, 30);
    ellipse( 110, 330, 40, 40);
  }
}
