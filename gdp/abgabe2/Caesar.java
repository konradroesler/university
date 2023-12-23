public class Caesar {
	public static void main(String[] args){
		int k = (int) (Integer.parseInt(args[0]) % 26);
		
		// Loop, um die Verschlüsselung für jeden Input durchzuführen
		for (int i = 1; i < args.length; i++) {
			char[] buchstaben = args[i].toCharArray();
			// Ausgabe der einzelnen Ergebnisse über die Konsole
			System.out.println(encrypt(buchstaben, k));
		}
	}
	
	// Eingabe: ein Eingabeargument als Array von Charactern,
	// Ausgabe: selbes Array, wobei jeder Eintrag manipuliert/verschoben wurde
	public static char[] encrypt(char[] arg, int k){
		// Jeder Buchstabe wird für sich betrachtet
		for (int i = 0; i < arg.length; i++){
			// Verschlüsselung für Großbuchstaben
			if (arg[i] >= 65 && arg[i] <= 90){
				// Fallbetrachtung: der Buchstabencode ist nach 
				// dem Verschieben außerhalb der zulässigen range
				if (arg[i] + k > 90){
					arg[i] = (char) (((int) arg[i]) + (k - 26));
				} else if (arg[i] + k < 65){
					arg[i] = (char) (((int) arg[i]) + (k + 26));
				} else {
					// Normalfall
					arg[i] += k; 
				}
			// Verschlüsselung für Kleinbuchstaben
			} else if (arg[i] >= 97 && arg[i] <= 122){
				// Fallbetrachtung: der Buchstabencode ist nach
				// dem Verschieben außerhalb der zulässigen range
				if (arg[i] + k > 122){
					arg[i] = (char) (((int) arg[i]) + (k - 26));
				} else if (arg[i] + k < 97){
					arg[i] = (char) (((int) arg[i]) + (k + 26));
				} else {
					// Normalfall
					arg[i] += k; 
				}
			// Unzulässige Zeichen werden nicht verändert
			}
		}
		return arg; 	
	}
}
