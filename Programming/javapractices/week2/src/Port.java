
public abstract class Port {
    public abstract void open();

    public abstract void close();

    public abstract void send();
    
    int idPort;

    public Port(int idPort) {
        super();
        this.idPort = idPort;
    }

    public int getIdPort() {
        return idPort;
    }

    public void setIdPort(int idPort) {
        this.idPort = idPort;
    }


    @Override
    public String toString() {
        return "Port [idPort=" + idPort + "]";
    }

} 
