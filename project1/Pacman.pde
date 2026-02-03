/**
 * Represents the Pacman character.
 * Extends the Actor class and implements a directional grid-based movement system with an input buffer.
 * Utilizes PVectors for positioning and 2D transformation matrices for the character's orientation.
**/


class Pacman extends Actor {
  float angle = 0;
  int curX = 0;
  int curY = 0;

  float nextAngle = 0;
  int nextX = 0;
  int nextY = 0;
  
  Pacman(int x, int y) {
    super(x, y);
  }
  
  void setDir(int dx, int dy, float a) {
    /* buffers pacman's next intended direction and rotation angle */
    
    nextX = dx;
    nextY = dy;
    nextAngle = a;
  }
  
  void update() {
    /* updates pacman's position and rotation angle */
    
    if (validMove(nextX, nextY)) {
      curX = nextX;
      curY = nextY;
      angle = nextAngle;
    }

    // keeps moving towards the same direction
    if (frameCount % 15 == 0 && validMove(curX, curY)) {
      gridX += curX;
      gridY += curY;

      // handles teleportation passage in the middle of maze
      if (gridX < 0)
        gridX = maze[0].length - 1;
      else if (gridX >= maze[0].length) 
        gridX = 0;
      
      updatePVector();
    }
  }
  void display() {
    /* uses a transformation matrix to rotate pacman's orientation */
    
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle); 
    fill(255, 230, 0);
    arc(0, 0, cellSize*0.8, cellSize*0.8, 0.5, 5.8, PIE); // pacman is represented by a yellow arc
    popMatrix();
  }
}
