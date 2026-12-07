package exercise3;

public class Test {

    public static void main(String[] args) {
        Figure[] figures = new Figure[100];

        figures[0] = new Circle(10, new Position(0, 0));
        figures[1] = new Circle(20, new Position(1, 1));
        figures[2] = new Rectangle(3, 12);
        figures[3] = new Rectangle(4, 5);
        figures[4] = new Square(32);
    }
}