int [] randomCounts;

void setup() {
   size(640,240); 
   randomCounts = new int[20];
}

void draw() {
  background(0);
  // Color 0 = black 255 = white
  int index = int(random(randomCounts.length));
  //println("val:" + index);
  println(random(1));
  randomCounts[index]++;
  
  stroke(0);
  fill(175);
  int w = width/randomCounts.length;
  
  for (int x = 0; x < randomCounts.length; x++) {
    // rect -> x,y width, height
    rect(x*w, height-randomCounts[x], w-1, randomCounts[x]);  
  }
}
