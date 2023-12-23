import java.io.*;

public class enthalten {
	public static void main(String[] args) {
		int[] a = new int[] {1, 3, 5, 7, 8, 9};
		int b = 2;
		boolean x = false;
		for (int e : a) {
			if (e == b) {
				System.out.println("Ist enthalten.");
				x = true;
			}
		}
		if (x == false) {
			System.out.println("nicht enhalten.");
		}

	}
}
