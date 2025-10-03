// ===============================
// ACTIVIDAD 19 - AGUS (versión sin imágenes)
// ===============================

float x, y;
float xSpeed = 4;
float ySpeed = 3;
float diametro = 60;
color elipseColor;

void setup() {
  size(900, 600);
  x = width/2;
  y = height/2;
  elipseColor = color(255, 0, 0);
}

void draw() {
  // Fondo de color en lugar de imagen
  background(200, 220, 255); 
  
  // Elipse animada
  fill(elipseColor);
  noStroke();
  ellipse(x, y, diametro, diametro);
  
  // Movimiento
  x += xSpeed;
  y += ySpeed;
  
  // Rebote
  if (x > width - diametro/2 || x < diametro/2) xSpeed *= -1;
  if (y > height - diametro/2 || y < diametro/2) ySpeed *= -1;
  
  // Iniciales
  drawInitials();
}

void drawInitials() {
  stroke(0);
  strokeWeight(6);
  noFill();
  
  // A
  line(100, 500, 130, 400);
  line(160, 500, 130, 400);
  line(115, 450, 145, 450);
  
  // G
  ellipse(230, 450, 80, 100);
  line(230, 450, 250, 450);
  line(250, 450, 250, 480);
  
  // U
  line(300, 400, 300, 480);
  line(340, 400, 340, 480);
  arc(320, 480, 40, 40, 0, PI);
  
  // S
  arc(400, 430, 60, 50, PI, TWO_PI);
  arc(400, 470, 60, 50, 0, PI);
}

void mousePressed() {
  elipseColor = color(random(255), random(255), random(255));
  xSpeed = random(-6, 6);
  ySpeed = random(-6, 6);
  if (abs(xSpeed) < 1) xSpeed = 2;
  if (abs(ySpeed) < 1) ySpeed = 2;
}
