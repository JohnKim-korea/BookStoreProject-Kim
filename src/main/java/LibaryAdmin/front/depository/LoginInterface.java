package LibaryAdmin.front.depository;

import java.util.List;

import LibaryAdmin.common.model.MemberVO;

public interface LoginInterface {
	
	public abstract int RegistMember(MemberVO vo);
	
	public abstract MemberVO SelectOneMember(String value);
	
	public abstract int UpdateMember(MemberVO vo);
	
	public abstract int DeleteMember(String value);
	
	public abstract int DeletePurChase(String value);
	
	public abstract int DeleteInquire(String value);
	
	public abstract int DeleteFreeBoard(String value);
	
	public abstract boolean checkPurReceipt(String value);
	
	public abstract List<String> InquireImgList(String value);
	
	public abstract List<String> FreeBoardImgList(String value);

}
