package exercise3;

public class MouseEventManager {
    MouseEventObserver[] observers;

    public void suscribe(Figure figure) {
        System.out.println("Figure suscribed");
    }

    public void notifyMove() {
        System.out.println("Figure moved");
    }

    public MouseEventManager(MouseEventObserver[] observers) {
        this.observers = observers;
    }
    
    
}