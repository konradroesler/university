public class Kaese extends Speise 
{
    public Kaese(String name, int menge) {
        super(name, menge);
    }

    public boolean essen() {
        if (this.menge >= 20) {
            this.menge -= 20;
            return true;
        } else {
            this.menge = 0;
            return false;
        }
    }

    @Override
    public String toString() {
        return String.format("Kaese (%s, %d g)", this.get_name(), this.get_menge());
    }
}
