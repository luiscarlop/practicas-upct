public class Guitar implements Payable {
    private String level;
    
    public Guitar(String level) {
        super();
        this.level = level;
    }

    public String getLevel() {
        return level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    @Override
    public void pay(int p) {
        // TODO Auto-generated method stub
        
    }


    @Override
    public String toString() {
        return "Guitar class level " + level;
    }
}
