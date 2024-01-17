public abstract class Lebensmittel 
{
    private final String name;
    protected int menge; // in Milliliter bzw. Gramm

    public Lebensmittel(String name, int menge) {
        this.name = name;
        this.menge = menge;
    }

    public abstract boolean essen();

    public abstract boolean trinken();

    public String toString() {
        return "Lebensmittel";
    }

    public String get_name() {
        return this.name;
    }

    public int get_menge() {
        return this.menge;
    }
}
