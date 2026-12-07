public class TCP extends Port {
    @Override
    public void close() {
        // Implementation of close method
    }

    @Override
    public void send() {
        // Implementation of send method
    }

    @Override
    public void open() {
        // Implementation of open method
    }
    public TCP(int idPort, int idTCP) {
        super(idPort);
        this.idTCP = idTCP;
    }

    int idTCP;

    public int getIdTCP() {
        return idTCP;
    }

    public void setIdPort(int idTCP) {
        this.idTCP = idTCP;
    }

    public String toString() {
        return "TCP [idPort=" + idPort + ", idTCP=" + idTCP + "]";
    }
}
