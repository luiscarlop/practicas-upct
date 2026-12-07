package exercise3;

public abstract class Figure implements MouseEventObserver {
    public abstract double area();

    public Position position;
    public MouseEventManager mouseEventManager;
    
    @Override
    public void move(double deltaX, double deltaY) {
        // TODO Auto-generated method stub
        position.x += deltaX;
        position.y += deltaY;
    }

    @Override
    public String toString() {
        return "Figure []";
    }
    
}