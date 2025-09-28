package entity;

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
public class Topic {
	
	private int topicId;
    private int courseId;  
    private String topicName;
    private String createdAt;
    
	public Topic(int courseId, String topicName) {
		super();
		this.courseId = courseId;
		this.topicName = topicName;
		LocalDateTime nowFull = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String uploaded_at = nowFull.format(formatter);
		this.createdAt = uploaded_at;
	}
	public Topic(String topicName, String createdAt) {
		super();
		this.topicName = topicName;
		this.createdAt = createdAt;
	}
	
    
    
}
