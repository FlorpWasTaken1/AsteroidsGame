//your variable declarations here
Spaceship ship = new Spaceship();
Star[] stars = new Star[500];
ArrayList<Bullet> shot = new ArrayList<Bullet>();
ArrayList<Asteroid> rock = new ArrayList<Asteroid>();
public void setup() 
{
  size(800,800);
  for(int i = 0;  i < stars.length; i++){
   stars[i] = new Star(); 
  }
  for(int i = 0; i< 20; i++){
  rock.add(new Asteroid());
  }
  

}
public void draw() 
{
  //your code here
  background(0);
  for(int i = 0;  i < stars.length; i++){
   stars[i].show(); 
 }
  ship.move();
  ship.show();
  for(int i = 0; i < rock.size(); i++){
    rock.get(i).move(); 
    rock.get(i).show();
  }
    if(shot.size() > 0){
      for(int i = 1; i < shot.size(); i++){
        shot.get(i).show();
        shot.get(i).move();
        for(int x = 0; x < rock.size(); x++){
          float d = dist(shot.get(i).getMyCenterX(), 
          shot.get(i).getMyCenterY(),
          rock.get(x).getMyCenterX(), 
          rock.get(x).getMyCenterY());
          
    if(d <= 20){
      shot.remove(i);
      i--;
      rock.remove(x);

    }
        }
      }
    }
}
public void keyPressed()
{
  if(key == 'w'){
    ship.accelerate(1);}
  if(key == 'h'){
    ship.goHyper();}
  if(key == 'a'){
    ship.turn(-30);}
  if(key == 'd'){
    ship.turn(30);}
  if(key == 's'){
    ship.slowSpeed(2);}
  if(key == ' '){
    shot.add(new Bullet(ship));
    System.out.println(shot.size());
  }
}
