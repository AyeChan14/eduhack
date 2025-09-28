package entity;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

public class Course {
	private int course_id,price;
	private String title,description,duration,imagePath;
	private String created_at;
	
	public Course(String title, String description, String duration, String status) {
		super();
		this.title = title;
		this.description = description;
		this.duration = duration;
		
	}
	public Course(String title, String description, String duration) {
		super();
		this.title = title;
		this.description = description;
		this.duration = duration;
	}
	public Course(int course_id, int price, String title, String description, String duration, String imagePath) {
		super();
		this.course_id = course_id;
		this.price = price;
		this.title = title;
		this.description = description;
		this.duration = duration;
		this.imagePath = imagePath;
	}
	public Course(int price, String title, String description, String duration, String imagePath) {
		super();
		this.price = price;
		this.title = title;
		this.description = description;
		this.duration = duration;
		this.imagePath = imagePath;
		LocalDateTime nowFull = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String uploaded_at = nowFull.format(formatter);
		this.created_at = uploaded_at;
	}
	
	
	
	
	
	

}
