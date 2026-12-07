public class TestInterface {
    public static void main(String[] args) {
        Payable v_Payable[] = new Payable[5];
        v_Payable[0] = new Guitar("Beginner");
        v_Payable[1] = new Guitar("Intermediate");
        v_Payable[2] = new Canoe("Monoplace");
        v_Payable[3] = new Canoe("Biplace");
        v_Payable[4] = new Canoe("Triplace");

        for (int i = 0; i < v_Payable.length; i++) {
            System.out.println(v_Payable[i]);
        }
        
    }
}
