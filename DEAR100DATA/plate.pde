class Plate {
  float x, y;
  float diameter;
  PImage img;

    Plate(float x, float y, float diameter, PImage img) {
      
    this.x = x;
    this.y = y;
    this.diameter = diameter;
    this.img = img;
  }
  
  void display() {
    imageMode(CENTER);
    image(img, x, y, diameter, diameter);
    
  }
}
