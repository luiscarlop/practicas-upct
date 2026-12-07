package exercise3;

public class Circle extends Figure {
    private double radius;
    Position position;

    public Circle(double radius, Position position) {
        super();
        this.radius = radius;
        this.position = position;
    }

    @Override
    public void move(double x, double y) {
        // Implement the move method
    }

    @Override
    public double area() {
        // TODO Auto-generated method stub
        return Math.PI * Math.pow(radius, 2);
    }

    
}