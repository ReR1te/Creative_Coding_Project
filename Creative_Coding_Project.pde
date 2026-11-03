//Global Variables
int position_line_x = 50;
int position_line_y = 100;



void setup(){
  size(1000,200);  //size is 1000x200 
  background(255);  //background is white
  //noStroke();  //no outline on my shapes
  pixelDensity(1);  //told me to do this
}

void draw(){
  
  //test
  //rect(200,100,20,20);
  //fill(255,255,1);
  
  line(50,100,950,100);
 }
 
//Classes
class rectangle {
  int height;
  int upperBound;
  int lowerBound;
  boolean colour;
  int xPos;
  int yPos;
  
  rectangle(int nheight, int x, int y){
    nheight = 50;
    x = position_line_x;
    y = position_line_y;
    
    
  }
  
  
  
  void display(){
  rect(position_line_x, position_line_y, 10, 50);
  fill(255,1,1);
  }
}




//Need to make classes and learn how to add randomness
//one class for smokey attack me and another for me attack smokey
//four possible senarios with different times
