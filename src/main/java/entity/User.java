package entity;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import jakarta.servlet.http.Part;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class User {

	private int user_id;
    private String name;
    private String email;
    private String password;
    private Role role;
    private String created_at;
    private String image;
    private String specialization;
    private String status;
    
    
   

	public User(String name, String email, Role role,String password, String image) {
		super();
		this.name = name;
		this.email = email;
		this.password = password;
		this.role = role;
		this.image = image;
	}



	public User(int user_id, String name, String email, String password, Role role, String image) {
		super();
		this.user_id = user_id;
		this.name = name;
		this.email = email;
		this.password = password;
		this.role = role;
		this.image = image;
	}



	public User(String name, String email, String password) {
		super();
		this.name = name;
		this.email = email;
		this.password = password;
	}



	public User(String name, String email, String specialization,Role role,String filePath) {
		this.name = name;
		this.email = email;
		this.specialization=specialization;
		this.role = role;
		this.password = "";
		this.image = filePath;
		LocalDateTime nowFull = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String uploaded_at = nowFull.format(formatter);
		this.created_at = uploaded_at;
		this.status = "pending";
	}



	
	
	
	
    
    
	
}
