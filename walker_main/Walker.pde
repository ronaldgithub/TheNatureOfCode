class Walker {
  // Objects have a constructor where they are initialized.
  
  int x;
  int y;
  
  Walker() {
    // Objects have data.
    this.x = width / 2;
    this.y = height / 2;
  }
  
    // Objects have methods.
  void show() {
    stroke(0);
    point(this.x, this.y);
  }
  
 void   step() {
    //{!1} 0, 1, 2, or 3. The random choice determines the step.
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
