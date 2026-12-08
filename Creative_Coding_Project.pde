//Global Variables
int position_line_x = 25;    //These are for the next position on the line
int position_line_y = 230;
int shapeWidth = 12;
ArrayList<rectangleShape> rects = new ArrayList<rectangleShape>();    //rectangles array initialisation
ArrayList<triangleShape> tris = new ArrayList<triangleShape>();    //triangles array initialisation
ArrayList<ellipseShape> ells = new ArrayList<ellipseShape>();    //ellipses array initialisation

void setup() {
  size(1550, 250);  //size is 1550x250
  background(255);  //background is white
  noStroke();  //no outline on my shapes
  pixelDensity(1);  //told me to do this

  Table table = loadTable("cat_interactions_v2.csv", "header");

  for (TableRow row : table.rows()) {
    String who = row.getString("who");
    String action = row.getString("action");
    int duration = row.getInt("duration");
    println(who, action, duration);

    boolean cat = who.equals("smokey");

    if (action.equals("nice")) {
      addRectangle(duration * 25, cat);
    } else if (action.equals("attack")) {
      addTriangle(duration * 25, cat);
    } else if (action.equals("stare")) {
      addEllipse(duration * 25, cat);
    }
  }
}

void draw() {
  background(255);
  strokeWeight(5);

  for (int i = 0; i < rects.size(); i++) {
    rects.get(i).display();
  }

  for (int i = 0; i < tris.size(); i++) {
    tris.get(i).display();
  }

  for (int i = 0; i < ells.size(); i++) {
    ells.get(i).display();
  }
}

void addRectangle(int h, boolean cat) {
  rects.add(new rectangleShape(h, position_line_x, position_line_y, cat));
  position_line_x = position_line_x + shapeWidth + 2;
}

void addTriangle(int h, boolean cat) {
  tris.add(new triangleShape(h, position_line_x, position_line_y, cat));
  position_line_x = position_line_x + shapeWidth + 2;
}

void addEllipse(int h, boolean cat) {
  ells.add(new ellipseShape(h, position_line_x, position_line_y, cat));
  position_line_x = position_line_x + shapeWidth + 2;
}

 //Classes
  class rectangleShape {
    int vertLength;
    boolean catStarted;
    float offset;
    int xPos;
    int yPos;

    rectangleShape(int nheight, int x, int y, boolean cat) {
      vertLength = nheight;
      xPos = x;
      yPos = y;
      catStarted = cat;
      offset = random(1000);
    }

    void display() {
      if (catStarted) {
        fill(150);
      } else {
        fill(255, 1, 1);
      }
      float h = vertLength * map(noise(offset + frameCount * 0.02), 0, 1, 0.7, 1.3);
      rect(xPos, yPos - h, shapeWidth, h, shapeWidth / 2, shapeWidth / 2, 0, 0);
    }
  }

  class triangleShape {
    int vertLength;
    boolean catStarted;
    float offset;
    int xPos;
    int yPos;

    triangleShape(int nheight, int x, int y, boolean cat) {
      vertLength = nheight;
      xPos = x;
      yPos = y;
      catStarted = cat;
      offset = random(1000);
    }

    void display() {
      if (catStarted) {
        fill(150);
      } else {
        fill(255, 1, 1);
      }
      float h = vertLength * map(noise(offset + frameCount * 0.03), 0, 1, 0.7, 1.3);
      triangle(xPos, yPos, xPos + shapeWidth, yPos, xPos + shapeWidth / 2, yPos - h);
    }
  }

  class ellipseShape {
    int vertLength;
    boolean catStarted;
    float offset;
    int xPos;
    int yPos;

    ellipseShape(int nheight, int x, int y, boolean cat) {
      vertLength = nheight;
      xPos = x;
      yPos = y;
      catStarted = cat;
      offset = random(1000);
    }

    void display() {
      if (catStarted) {
        fill(150);
      } else {
        fill(255, 1, 1);
      }
      float h = vertLength * map(noise(offset + frameCount * 0.01), 0, 1, 0.7, 1.3);
      ellipse(xPos + shapeWidth / 2, yPos - h / 2, shapeWidth, h);
    }
  }
