public class Wuerfel {

	public static void main(String[] args) {
		// Anzahl an Seiten des Würfels
		int N=Integer.parseInt(args[0]);
	    // Notwendige Anzahl hintereinanderfolgende Würfe bis Gewinn
		int K=Integer.parseInt(args[1]); 
		// Anzahl simulierter Spiele
		int S=Integer.parseInt(args[2]); 
		// Anzahl der Versuche über alle Spiele
		long gesamtSpiele = 0;
		
		// for-Schleife, S mal ausgeführt
		for(int i=0;i<S;i++) {
			// gewürfelte Zahl 
			int wuerfel=0;
			// Gewinn Strähne 
			int counter=0; 
			// Würfe in diesem Spiel
			int anzahlWuerfe=0; 
			while (counter<K) {
				// Es wird gewürfelt
				wuerfel = (int) (Math.random()*N) + 1;
				anzahlWuerfe+=1; 
				// Bei Gewinn wird die Strähne um eins erhöht
				if (wuerfel==N) {
					counter+=1; 
				}
				else {
					counter=0;
				}
			}
			// Alle Versuche werden summiert
			gesamtSpiele += anzahlWuerfe;
		}
		// Durschnitt wird errechnet und ausgegeben
		System.out.println((float) (gesamtSpiele)/S);
	}
}
