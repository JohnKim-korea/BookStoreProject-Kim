package LibaryAdmin.common.model;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
@Alias("InquiryVO")
public class InquiryVO extends BaseSearchVO{
	private String ID;				// 고유 PK
	private String TITLE;
	private String 질문;
	private String 답변;
	private String USER_ID;
	private String 이름;
	private String 답변자;
	private String 이미지;			// 오리지널 이미지 이름
	private String IMGNAME;			// 저장될 이미지 이름
	private Timestamp 답변일;
	private Timestamp 등록일;
	private Timestamp 수정일;
	private String 문의여부;
	
}
