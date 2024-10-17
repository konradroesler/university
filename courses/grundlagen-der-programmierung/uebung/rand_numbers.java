import java.io.*;

public class rand_numbers{
	public static void main(String[] args){
		int N = Integer.parseInt(args[0]);
		for (int i = 0; i < N; i++){
			int rand = (int) (Math.random() * 11) - 5;
			System.out.println(rand);
		}
	}
}
