public class Mate extends Getraenk 
{
    public Mate(String name) {
        super(name, 500);
    }
    
    public boolean trinken() {
        if (this.menge >= 100) {
            this.menge -= 100;
            return true;
        } else {
            this.menge = 0;
            return false;
        }
    }

    @Override
    public String toString() {
        return String.format("Mate (%s, %d ml)", this.get_name(), this.get_menge());
    }
}
