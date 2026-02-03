/**
 * Base class representing moving entities within the game.
 * Movement implemented with Pvectors with valid positions the center of the grid cells.
**/
 
class Actor {
  int gridX, gridY;
  PVector pos;
  
  Actor(int x, int y) { 
    gridX = x;
    gridY = y;
    updatePVector();
  }

  void updatePVector() {
    /**
        updates actor vector with new position
        always positions actor in the middle of a cell
    **/
    
    pos = new PVector(gridX * cellSize + cellSize/2, gridY * cellSize + cellSize/2); 
  }
  
  boolean validMove(int dx, int dy) {
    /** checks movement validity against maze walls **/
    
    int nx = gridX + dx;
    int ny = gridY + dy;
    
    if (nx < 0 || nx >= maze[0].length) //  enables teleportation passage
      return true;
    
    return maze[ny][nx] != 1;
  }
}
