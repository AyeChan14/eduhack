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
public class TopicFile {

	private int file_id;
    private int topic_id;
    private String file_name;
    private String file_path;
    private String file_description;
    private String file_type;
    private int download_count;
    private String uploaded_at;
    
    
    
	public TopicFile(String file_name, String file_path, String file_description, String file_type, int download_count,
			String uploaded_at) {
		super();
		this.file_name = file_name;
		this.file_path = file_path;
		this.file_description = file_description;
		this.file_type = file_type;
		this.download_count = download_count;
		this.uploaded_at = uploaded_at;
	}

	public TopicFile(int file_id, int topic_id, String file_name, String file_path, String file_description,
			String file_type, int download_count, String uploaded_at) {
		super();
		this.file_id = file_id;
		this.topic_id = topic_id;
		this.file_name = file_name;
		this.file_path = file_path;
		this.file_description = file_description;
		this.file_type = file_type;
		this.download_count = download_count;
		this.uploaded_at = uploaded_at;
	}
	
	public TopicFile(int topic_id, String file_name, String file_path, String file_description,
			String file_type, int download_count) {
		super();
		this.topic_id = topic_id;
		this.file_name = file_name;
		this.file_path = file_path;
		this.file_description = file_description;
		this.file_type = file_type;
		this.download_count = download_count;
		LocalDateTime nowFull = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        this.uploaded_at = nowFull.format(formatter);
	}
	
    
    
	
    
    

    
    
    
}
