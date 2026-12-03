class Bullet extends Floater{
  Bullet(Spaceship theShip){
    myCenterX = theShip.getMyCenterX();
    myCenterY = theShip.getMyCenterY();
    myColor = 255;
    myXspeed = theShip.getMyXspeed();
    myYspeed = theShip.getMyYspeed();
    myPointDirection= ship.getMyPointDirection();
    accelerate(6);
    
  }
  public void show(){
    fill(myColor);
    ellipse((float)myCenterX,(float)myCenterY,10.0,10.0);
    
    
  }

  public void shoot(int n){
    shot.get(n).accelerate(3);
  }
  public float getMyCenterX(){return (float)myCenterX;}
  public float getMyCenterY(){return (float)myCenterY;}
  public void setMyCenterX(double n){myCenterX = n;}
  public void setMyCenterY(double n){myCenterY = n;}
  public float getMyXspeed(){return (float)myXspeed;}
  public float getMyYspeed(){return (float)myYspeed;}
  public float getMyPointDirection(){return (float)myPointDirection;}
  
  
}
