/**
 * Represents the collectible items in the maze.
**/
 
class Pellet {
  int gx;
  int gy; 
  
  PVector pos; 
  float angle = 0; 
  boolean active = true;
  boolean isSuper = false;
  
  Pellet(int x, int y, boolean s) {
    gx = x;
    gy = y;
    isSuper = s;
    
    pos = new PVector(gx * cellSize + cellSize/2, gy * cellSize + cellSize/2);
  }
  
  void display() {
    /* uses a transformation matrix to continuously rotate pellets */

    angle += 0.05;
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle);
    fill(isSuper ? color(255, 255, 0) : color(255, 184, 151));
    
    float size = isSuper ? cellSize * 0.4 : cellSize * 0.15;
    rect(0, 0, size, size);
    popMatrix();
  }
}
