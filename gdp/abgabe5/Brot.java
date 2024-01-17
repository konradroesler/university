public class Brot extends Speise
{
    public Brot(int nummer, int menge) {
        super(get_name(nummer), menge);
    }

    public static String get_name(int nummer) {
        if (nummer == 0) {
            return "Weißbrot";
        } else if (nummer == 1) {
            return "Schwarzbrot";
        } else if (nummer == 2) {
            return "Mischbrot";
        } else {
            return "Spezialbrot";
        }
    }

    public boolean essen() {
        if (this.menge >= 50) {
            this.menge -= 50;
            return true;
        } else {
            this.menge = 0;
            return false;
        }
    }

    @Override
    public String toString() {
        return String.format("Brot (%s, %d g)", this.get_name(), this.get_menge());
    }
}
