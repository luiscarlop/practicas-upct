public class Wireless extends Port {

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
    int idWRL;

    public int getIdWRL() {
        return idWRL;
    }

    public void setIdWRL(int iwWRL) {
        this.idWRL = iwWRL;
    }

    public Wireless(int idPort, int iwWRL) {
        super(idPort);
        this.idWRL = iwWRL;
    }

    @Override
    public String toString() {
        return "Wireless [idPort=" + idPort + ", iwWRL=" + idWRL + "]";
    }

}
