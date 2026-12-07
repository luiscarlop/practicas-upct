package exercise2;

import java.util.Arrays;

public class Order {
    int amount;
    int number;
    Printable items[];
    
    public int getAmount() {
        return amount;
    }

    public Order(int amount) {
        super();
        this.amount = amount;
        items = new Printable[1000];
        number = 0;
    }

    public void addPrintable(Printable item) {
        items[number++] = item;
    }

    @Override
    public String toString() {
        return "Order [amount=" + amount + ", number=" + number + ", items=" + Arrays.toString(items) + "]";
    }
    
}
