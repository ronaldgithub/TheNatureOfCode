class Walker {
  
  int x;
  int y;
  
  Walker() {
    this.x = width / 2;
    this.y = height / 2;
  }
  
  void show() {
    stroke(0);
    point(this.x, this.y);
  }
  
  void mouse_steps() {
      
  
  
  }
  
  void horizontal_step() {
    float r = random(1);
    
    if (r < 0.4) {
      x++;
    } else if ( r < 0.6) {
      x--;
    } else if ( r < 0.8) {
      y++;
    } else {
      y--;
    }  
  }
  
 void step() {
    int choice = floor(random(4));
    
    if (choice == 0) {
      this.x++;
    } else if (choice == 1) {
      this.x--;
    } else if (choice == 2) {
      this.y++;
    } else {
      this.y--;
    }
  }
}
