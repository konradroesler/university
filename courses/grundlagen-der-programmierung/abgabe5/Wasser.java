public class Wasser extends Getraenk 
{
    public Wasser(String name, int menge) {
        super(name, menge);
    }

    public boolean trinken() {
        if (this.menge >= 200) {
            this.menge -= 200;
            return true;
        } else {
            this.menge = 0;
            return false;
        }
    }
    
    @Override
    public String toString() {
        return String.format("Wasser (%s, %d ml)", this.get_name(), this.get_menge());
    }
}
