public class Test {

    public static void main(String[] args) {
        // Vector of Port objects
        // create 2 wireless + 3 TCP and save them in the vector
        // go through the vector and print the information of each object
        Port ports[] = new Port[5];
        ports[0] = new Wireless(2, 4);
        ports[1] = new Wireless(32, 45);
        ports[2] = new TCP(123, 545);
        ports[3] = new TCP(4245, 5345);
        ports[4] = new TCP(663, 2545);

        for (int i = 0; i < ports.length; i++) {
            System.out.println(ports[i]);
        }

        for (int i = 0; i < ports.length; i++) {
            ports[i].open();
        }
    }
}
