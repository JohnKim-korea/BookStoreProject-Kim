package LibaryAdmin.common.model;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
@Alias("NoticeVO")
public class NoticeVO extends BaseSearchVO{
	private String ID;
	private String TITLE;
	private String CONTENT;
	private String 저자;
	private String 활성화;
	private int 조회수;
	private int 우선순위;
	private Timestamp 등록일;
	private Timestamp 수정일; 
	private String 멀티미디어;
}
