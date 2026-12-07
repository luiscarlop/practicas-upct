package exercise3;

public class Rectangle extends Figure{

    double width;
    double height;

    
    public Rectangle(double width, double height) {
        this.width = width;
        this.height = height;
    }


    @Override
    public double area() {
        // TODO Auto-generated method stub
        return width * height;
    }
    
}