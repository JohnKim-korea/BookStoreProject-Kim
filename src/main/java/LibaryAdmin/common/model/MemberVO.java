package LibaryAdmin.common.model;

import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
@Alias("MemberVO")
public class MemberVO extends BaseSearchVO{
	
	private String USER_ID;
	private String NAME;
	private String ADDRESS;
	private String NICKNAME;
	private String EMAIL;
	private String BIRTH;
	private String GENDER;
	private String 전화번호;
	private String 로그인;	// 로그인방식
    private Timestamp 등록일;
    private Timestamp 수정일;
    
	
}
