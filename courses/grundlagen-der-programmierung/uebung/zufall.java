import java.io.*;

public class zufall {
	public static void main(String[] args){
		int n = Integer.parseInt(args[0]);
		int k = Integer.parseInt(args[1]);
	
		int[] counts = new int[k]; 	
		for (int i = 0; i < n; i++) {
			int val = (int) (Math.random() * k);
			counts[val] += 1;
		}	
		int max_count = 0;
		int min_count = 0;
		int max_val = 0;
		int min_val = 0;
		for (int i = 0; i < k; i++){
			if (counts[i] < min_count) {
				min_val = i;
				min_count = counts[i];
			}
			if (counts[i] > max_count) {
				max_val = i;
				max_count = counts[i];
			}
		}
		System.out.println("" + min_val + min_count + max_val + max_count);
	}
}

			
