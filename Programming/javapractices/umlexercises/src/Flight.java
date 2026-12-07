package umlexercises;

public class Flight                                                                     {
    private int flightNumber                                                            ;
    private String origin                                                               ;      
    private String destination                                                          ;
    private boolean isSafe                                                              ;     

    public Flight(int flightNumber, String origin, String destination, boolean isSafe)  {
        super()                                                                         ;
        this.flightNumber = flightNumber                                                ;   
        this.origin = origin                                                            ;
        this.destination = destination                                                  ;
        this.isSafe = isSafe                                                            ;}

    public Flight(int flightNumber, String destination, boolean isSafe)                 {               
        this.flightNumber = flightNumber                                                ;
        this.destination = destination                                                  ;
        this.isSafe = isSafe                                                            ;
        origin = "Madrid"                                                               ;}

    public int getFlightNumber()                                                        {
        return flightNumber                                                             ;}

    public String getOrigin()                                                           {          
        return origin                                                                   ;}

    public String getDestination()                                                      {
        return destination                                                              ;}

    public boolean isSafe() {
        return isSafe;
    }

    public int setFlightNumber(int flightNumber)                                        {
        return this.flightNumber = flightNumber                                         ;}

    public String setOrigin(String origin)                                              {
        return this.origin = origin                                                     ;}
    
    public String setDestination(String destination)                                    {
        return this.destination = destination                                           ;}

    public String toString()                                                            {
        return "Flight number " + flightNumber + " from origin " + origin
        + " and destination " + destination                                             ;}
        

}
