package p2;

public class Test {

	public static void main(String[] args) {
		try {
			DBConnect.getConnection();
			System.out.println("Connection Establish Successfully");
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}
	}

}
