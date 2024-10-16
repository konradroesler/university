
public class PlaetzchenPruefer {
	
	
	public static int pruefePlaetzchen(int anzahlPlaetzchen) { //Rückgabe zählt Anzahl der gegessenen Plätzchen. 
		if (anzahlPlaetzchen<=0) { //Wenn keine oder negative Plätzchen (was auch immer das sein soll...) vorhanden sind, kann nichts geprüft werden
			return 0;
		}
		if (anzahlPlaetzchen%2==0) {//Bei gerader Anzahl an Plaetzchen werden zwei gegessen und die Hälfte der verbleibenden Plätzchen weitergeprüft
			return pruefePlaetzchen((anzahlPlaetzchen-2)/2)+2;
		}
		else {//Bei ungerader Anzahl wird ein Plätzchen gegessen und die gesamte Restmenge weitergeprüft. Dies gilt auch für den Fall n=1!
			return pruefePlaetzchen((anzahlPlaetzchen-1))+1;
		}
	}
	
	public static void main(String[] args) {
		int anzahlPlaetzchen=Integer.parseInt(args[0]);
		System.out.println(pruefePlaetzchen(anzahlPlaetzchen));
	}
}
