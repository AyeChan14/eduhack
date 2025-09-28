package entity;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class StudentCourseInfo {

		private int studentId,courseId;
	 	private String name;
	    private String title;
	    private LocalDateTime date;

		public StudentCourseInfo(String name, String title, LocalDateTime date) {
			super();
			this.name = name;
			this.title = title;
			this.date = date;
		}

		public StudentCourseInfo(int studentId, int courseId) {
			super();
			this.studentId = studentId;
			this.courseId = courseId;
			LocalDateTime nowFull = LocalDateTime.now();
	        // Convert LocalDateTime to java.util.Date
	        this.date = nowFull;
		}
		
		public LocalDateTime getDate() {
	        return date;
	    }

	    public void setDate(LocalDateTime date) {
	        this.date = date;
	    }
}
