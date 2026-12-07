public class Canoe implements Payable {
    String tipoCanoe;
    
    @Override
    public String toString() {
        return "Canoe type " + tipoCanoe;
    }

    public Canoe(String tipoCanoe) {
        this.tipoCanoe = tipoCanoe;
    }

    @Override
    public void pay(int p) {
        // TODO Auto-generated method stub
        
    }

    public String getTipoCanoe() {
        return tipoCanoe;
    }

    public void setTipoCanoe(String tipoCanoe) {
        this.tipoCanoe = tipoCanoe;
    }

}
