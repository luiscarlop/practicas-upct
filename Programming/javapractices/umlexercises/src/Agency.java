package umlexercises;

public class Agency {
    Flight v_flights[];
    int cont;
    int size;

    public Agency(int size) {
        this.size = size;
        v_flights = new Flight[size];
        cont = 0;
    }

    public boolean addFlight(Flight flight){
        if (cont < size){
            v_flights[cont++] = flight;
            return true;
        }
    return false;
    }

    public boolean removeFlight(Flight flight){
        if (cont == 0) return false;
        if (cont == 1 && v_flights[0].getFlightNumber() == flight.getFlightNumber()){
            v_flights[0] = null;
            cont = 0;
            return true;
        } 
        if (cont == 1 && v_flights[0].getFlightNumber() != flight.getFlightNumber()) return false;
        
        for (int i = 0; i < cont; i++) {
            if (v_flights[i].getFlightNumber() == flight.getFlightNumber()) {
                v_flights[i] = v_flights[cont-1];
                v_flights[cont-1] = null;
                cont--;
                return true;
            }
        }
        
        return false;

    } 

    public void printFlightsWithOriginMadrid(){
        for (int i = 0; i < size; i++) {
            if (v_flights[i].getOrigin().equals("Madrid"))
                System.out.println(v_flights[i]);
            
        }
    }

    public void printFlights(){
        for (int i = 0; i < cont; i++){
            System.out.println(v_flights[i]);
        }
    }
}
