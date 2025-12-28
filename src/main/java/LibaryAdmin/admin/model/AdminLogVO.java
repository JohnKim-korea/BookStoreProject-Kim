package LibaryAdmin.admin.model;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import lombok.Data;

@Data
@Alias("AdminLogVO")
public class AdminLogVO extends BaseSearchVO{
	
	private int pk_num;
	private String 이름;
	private String 액션;
	private String 권한;
	private String 위치;
	private Timestamp 등록일;
	private String 내용;
	private String 성공여부;
	
}
