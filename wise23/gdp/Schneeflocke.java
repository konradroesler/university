public class Schneeflocke{

  public static int height = 800;
  public static int width = 800;
  public static int branches = 6;
  public static double damping = 0.4;

  public static void main(String[] args){
    StdDraw.setCanvasSize(width, height);
    drawSnowflake2(6, 0.5, 0.5, 0.2);
    //drawSnowflake(12, 0.5, 0.5, 0.2);
  }

  public static void drawSnowflake2(int depth, double x, double y, double len){
    if (depth > 0) {
      for (int i = 0; i < branches; i++) {
        double new_x = computeX(x,y,len,i * (360/branches));
        double new_y = computeY(x,y,len,i * (360/branches));
        StdDraw.line(x,y,new_x,new_y);
        drawSnowflake2(depth-1,new_x,new_y,(double) len * damping);
      }
    }    
  }

  public static double computeX(double x, double y, double len, double angle) {
    return x + len * Math.sin(angle * Math.PI / 180);
  }

  public static double computeY(double x, double y, double len, double angle) {
    return y + len * Math.cos(angle * Math.PI / 180);
  }

  public static void drawSnowflake(int depth, double x, double y, double len){
    if (depth > 0) {
      if (depth % 2 == 0) {
        StdDraw.line(x,y,x+len,y); 
        StdDraw.line(x,y,x-len,y);
        drawSnowflake(depth-1,x+len,y,len/1.5);
        drawSnowflake(depth-1,x-len,y,len/1.5);
      } else {
        StdDraw.line(x,y,x,y+len);
        StdDraw.line(x,y,x,y-len);
        drawSnowflake(depth-1,x,y+len,len/1.5);
        drawSnowflake(depth-1,x,y-len,len/1.5);
      }
    }
  }
}
