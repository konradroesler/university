import java.io.*;

public class transpose{
	public static void main(String[] args){
		int[][] weights = {{1,2,3},{4,5,6},{7,8,9}};
		int[][] new_weights = new int[3][3];
		for (int i = 0; i < weights.length; i++){
			for (int j = 0; j < weights[i].length; j++){
				new_weights[j][i] = weights[i][j];
			}
		}
		for (int i = 0; i < weights.length; i++){
			for (int j = 0; j < weights[i].length; j++){
				System.out.println(new_weights[i][j]);
			}
		}

	}
}


