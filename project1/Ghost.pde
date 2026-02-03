/**
 * Represents the ghosts in the game.
 * Inherits from the Actor class to handle grid/pixel movement. 
 * This class implements the moving behaviour of ghosts based on predefined strategies and their rendering, and different states (scatter, normal, scared).
 */


class Ghost extends Actor {
  color colour;
  boolean isScared = false;
  int scaredTimer = 0;
  Strategy strategy;
  PVector scatterPosition;
  boolean inStartArea = true;
  
  Ghost(int x, int y, color colour, Strategy strategy, PVector scatterPos) {
    super(x, y);
    this.colour = colour;
    this.strategy = strategy;
    this.scatterPosition = scatterPos;
  }
  
  void scare() {
    /** triggers scared state and sets timer **/
    
    isScared = true;
    scaredTimer = 400;
  }
  
  void update() {
    /** controls state and processes ghost movement **/
    
    if (isScared) { 
      scaredTimer--;      
      if (scaredTimer <= 0) 
        isScared = false; 
     }
     
    if (frameCount % 20 == 0) {
      PVector targetPos;

      if (frameCount < 200) // scatter mode: ghost scatter around maze
        targetPos = scatterPosition;
      else
        targetPos = getTargetPosition();
        
      if (inStartArea)
        forceExit();
      else
        move(targetPos);
      
      updatePVector();
    }
  }
  
  void forceExit() {
    /** hard-coded logic to force ghosts out of starting area **/
    
    if (gridX < 9)
      gridX++;
    else if (gridX > 9)
      gridX--;
    else if (gridY > 7)
      gridY--;
    
    if (gridX == 9 && gridY == 7)
      inStartArea = false; // exited start area
  }  
  
  PVector getTargetPosition() {
    /** 
     * calculates the target cell position based on ghost strategy 
     * returns a PVector representing the target cell
    **/
    
    int tx = pacman.gridX;
    int ty = pacman.gridY;
    
    if (strategy == Strategy.AMBUSH) {
      // 4 cells ahead of pacman
      tx += (pacman.curX * 4);
      ty += (pacman.curY * 4);
    }
    else if (strategy == Strategy.PANIC && dist(gridX, gridY, pacman.gridX, pacman.gridY) < 5) {
      // if too close retreats
      tx = 0;
      ty = 0;
    } 
    else if (strategy == Strategy.RANDOM) { 
      // random cell
      if (random(1) > 0.7) {
        tx = int(random(19)); 
        ty = int(random(19));
      }
    }
    return new PVector(tx, ty);
  }
  
  void move(PVector target) {
  /**
   * selects the neighbor cell that minimizes (or maximizes if scared)
   * the distance to the target. Prevents ghost from reentering the start area.
   */
    
    int moveX = 0;
    int moveY = 0;
    float bestDist = isScared ? -1 : 1000;
    
    int[][] moves = {{0, -1}, {0, 1}, {-1, 0}, {1, 0}};
    
    for (int[] move : moves) {
      if ( ! validMove(move[0], move[1]))
        continue;
      
      // prevents entering start area
      if (!inStartArea && gridY + move[1] > 7 && gridX + move[0] >= 7 && gridX + move[0] <= 11)
        continue;
      
      float distTest = dist(gridX + move[0], gridY + move[1], target.x, target.y);
      
      if ( (!isScared && distTest < bestDist) || (isScared && distTest > bestDist) ) {
        bestDist = distTest;
        moveX = move[0];
        moveY = move[1];
      }
    }
    gridX += moveX;
    gridY += moveY;
    
    // handle teleport
    if (gridX < 0) 
      gridX = maze[0].length - 1;
    else if (gridX >= maze[0].length)
      gridX = 0;
    }
  
  void display() {
  /**
  * renders the ghost
  * applies a scaling transformation for the scared state
  */
    pushMatrix();
    translate(pos.x, pos.y);
    if (isScared) {
      fill(0, 0, 255);
      scale(0.8 + 0.1 * sin(frameCount * 0.2));
    }
    else {
      fill(colour);
    }
    ellipse(0, 0, cellSize*0.8, cellSize*0.8);
    rect(0, cellSize*0.2, cellSize*0.8, cellSize*0.4);
    popMatrix();
  }
}
