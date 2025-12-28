package LibaryAdmin.common.model;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
@Alias("FreeBoardVO")
public class FreeBoardVO extends BaseSearchVO{
	private String ID;
	private String TITLE;
	private String CONTENT;
	private String 아이디;
	private String 이름;
	private int 조회수;
	private Timestamp 등록일;
	private Timestamp 수정일; 
	private String 멀티미디어;
}
