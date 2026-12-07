package umlexercises;

public class Test {
    
    public static void main(String[] args) {
        Flight flight1 = new Flight(1234, "Madrid", "London", true)                 ;
        Flight flight2 = new Flight(5678, "Barcelona", false)                           ;
        Flight flight3 = new Flight(345, "Murcia", "Tokio", true)                           ;
        Flight flight4 = new Flight(38423, "Paris","Rome", true)                           ;
        Flight flight5 = new Flight(9748, "Los Angeles", false)                           ;
        Flight flight6 = new Flight(7456, "Barajas","Paris", true)                           ;
        Flight flight7 = new Flight(290, "Berlin", false)                           ;
        

        Agency elCorteIngles = new Agency(3)                                     ;
        
        if (elCorteIngles.addFlight(flight1)) {
            System.out.println("Flight added successfully")                             ;
        } else {
            System.out.println("Flight could not be added")                             ;
        }
        if (elCorteIngles.addFlight(flight2)) {
            System.out.println("Flight added successfully")                             ;
        } else {
            System.out.println("Flight could not be added")                             ;
        }
        if (elCorteIngles.addFlight(flight3)) {
            System.out.println("Flight added successfully")                             ;
        } else {
            System.out.println("Flight could not be added")                             ;
        }
        if (elCorteIngles.addFlight(flight4)) {
            System.out.println("Flight added successfully")                             ;
        } else {
            System.out.println("Flight could not be added")                             ;
        }

        elCorteIngles.printFlights();
        System.out.println("\n");
        elCorteIngles.printFlightsWithOriginMadrid();
        elCorteIngles.removeFlight(flight2);
        System.out.println("\n");
        elCorteIngles.printFlights();
        
        
        
    }
}
