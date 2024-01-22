class A
{
    public int t = 1;

    public static void main(String[] args) {
        System.out.println("Why is this printing");
    }

    public void print() {
        System.out.println(t);
    }
}

class B extends A
{
    public int t = 2;

    public B() {}

    @Override
    public void print() {
        super.print();
        System.out.println(t);
    }
}

public class Test
{
    public static void main(String[] args) {
        A a;

        a = new B();

        System.out.println(a.t);
        a.print();
    } 
}
