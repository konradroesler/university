public class binom{
	public static void main(String[] args){
		double n = Integer.parseInt(args[0]);
		double k = Integer.parseInt(args[1]);
		if (n < k || k < 0) {
			System.out.println(0.0);
		} else {
			System.out.println(binom(n, k));
		}
	}
	public static double binom(double n, double k){
		return fac(n) / (fac(k) * fac(n-k));
	}
	public static double fac(double x){
		if (x > 0)
			return x * fac(x-1);
		else
			return 1;
	}
}
