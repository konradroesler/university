public class Banner {

    // Definition des Zeichensatzes für 0123456789-
    static String[][] fontChars = {{
            "  ###   ",
            " #   #  ",
            "#     # ",
            "#     # ",
            "#     # ",
            " #   #  ",
            "  ###   "}, {
            "   #    ",
            "  ##    ",
            " # #    ",
            "   #    ",
            "   #    ",
            "   #    ",
            " #####  "}, {
            " #####  ",
            "#     # ",
            "      # ",
            " #####  ",
            "#       ",
            "#       ",
            "####### "}, {
            " #####  ",
            "#     # ",
            "      # ",
            " #####  ",
            "      # ",
            "#     # ",
            " #####  "}, {
            "#       ",
            "#    #  ",
            "#    #  ",
            "#    #  ",
            "####### ",
            "     #  ",
            "     #  "}, {
            "####### ",
            "#       ",
            "#       ",
            "######  ",
            "      # ",
            "#     # ",
            " #####  "}, {
            " #####  ",
            "#     # ",
            "#       ",
            "######  ",
            "#     # ",
            "#     # ",
            " #####  "}, {
            "####### ",
            "#    #  ",
            "    #   ",
            "   #    ",
            "  #     ",
            "  #     ",
            "  #     "}, {
            " #####  ",
            "#     # ",
            "#     # ",
            " #####  ",
            "#     # ",
            "#     # ",
            " #####  "}, {
            " #####  ",
            "#     # ",
            "#     # ",
            " ###### ",
            "      # ",
            "#     # ",
            " #####  "}, {
            "        ",
            "        ",
            "        ",
            " #####  ",
            "        ",
            "        ",
            "        "}};

    
    //Warum heißen alle Haie Jan? Weil die sind ja im OzeJan.
    
    public static void main(String[] args) 
    {
        String number = args[0];
        int amountOfDigits = number.length();
        
        //String is converted to an array with one digit per Index
        int[] digitList= new int[amountOfDigits]; //New List to save the to be printed digits
        String newNumber;
    	for (int i=0;i<number.length();i++) {
    		newNumber=number.substring(i,i+1); //Creates new substring of length 1 (the next digit to be added to the digitList)
    		if (i==0 && newNumber.charAt(0)==45) { //Minus-sign is assigned the 10th place in the given array, therefore is given the value 10
    			newNumber="10";
    		}
    		digitList[i]=Integer.parseInt(newNumber);
    	}
    	
    	//Print the number using the fontChars-method; digits are printed linewise from left to right, repeating 7 times for the seven lines
        for (int i=0; i<7;i++) {
        	for (int j=0; j<amountOfDigits;j++) {
        		System.out.print(fontChars[digitList[j]][i]);
        	}
        	System.out.println(); //necessary to allow hashtags to be located under each other!
        }
        
    }
}
