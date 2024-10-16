public class Deduplikator{
	public static void main(String[] args){
    // Es wird ein Array initialisiert, in dem alle double Werte 
    // gespeichert werden.
    double[] numbers = new double[args.length];
    for (int i = 0; i < args.length; i++){
      numbers[i] = Double.parseDouble(args[i]);
    }
    // Jedes Argument wird einzelnd gegen alle andere Argumente geprüft.
		for (int i = 0; i < args.length; i++){
      // Es wird grundsätzlich davon ausgegangen, dass jedes Argument 
      // einzigartig ist.
			boolean einzigartig = true;
			for (int k = 0; k < args.length; k++){
        // Ist es nicht einzigartig, wird es mit einer Flag markiert.
				if (numbers[i] == numbers[k] && i > k){
          einzigartig = false;
          break;
				}
			}
      // Es werden nur die Argumente ausgegeben, welche nach der
      // Prüfung als einzigartig markiert sind.
			if (einzigartig) {
				System.out.println(numbers[i]);
			}
		}
	}
}
