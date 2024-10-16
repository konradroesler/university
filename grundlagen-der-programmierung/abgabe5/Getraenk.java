public abstract class Getraenk extends Lebensmittel
{
    public Getraenk(String name, int menge) {
        super(name, menge);         
    }

    public abstract boolean trinken();

    public boolean essen() {
        return false;
    }
}
