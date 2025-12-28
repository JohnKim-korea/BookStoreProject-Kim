package LibraryAdmin.front.service;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.common.model.MemberVO;
import LibaryAdmin.front.depository.LoginInterface;

@Service
public class LoginService {
	
	@Autowired
	LoginInterface loginInterface;
	
	@Autowired
	NaverService naverService;
	
	@Autowired
	KaKaoService kakaoService;
	
	String inquirePath = System.getProperty("user.home") + File.separator + "Documents" + File.separator+"InquireIMG"+File.separator;
	
	String freeBoardPath = System.getProperty("user.home") + File.separator + "Documents" + File.separator + "freeBoardImage" + File.separator;
	
	
	public MemberVO SelectOneMember(String value) {
		return loginInterface.SelectOneMember(value);
	}
	
	@Transactional
	public int RegistMember(MemberVO vo) {
		return loginInterface.RegistMember(vo);
		
	}
	
	@Transactional
	public int UpdateMember(MemberVO vo) {
		return loginInterface.UpdateMember(vo);
	}
	
	
	public void setTokenCookie (HttpServletResponse response,String access_token,String refresh_token) {	
		Cookie access_Token_Cookie = new Cookie("access_token", access_token);
		access_Token_Cookie.setMaxAge(3600);
		access_Token_Cookie.setPath("/");
		response.addCookie(access_Token_Cookie);
		
		if(StringUtils.isNotBlank(refresh_token)) {
			Cookie refresh_token_Cookie = new Cookie("refresh_token", refresh_token);
			refresh_token_Cookie.setPath("/");		
			response.addCookie(refresh_token_Cookie);	
		}
	}
	
	
	public String getRefresh_Token(HttpServletRequest request) { 
	    Cookie[] cookies = request.getCookies();
	    if (cookies != null) { 
	        for (Cookie cookie : cookies) {
	            if ("refresh_token".equals(cookie.getName())) {
	                return cookie.getValue();
	            }
	        }
	    }
	    return ""; 
	}
	
	public String getAccess_Token(HttpServletRequest request) { 
	    Cookie[] cookies = request.getCookies();
	    if (cookies != null) { 
	        for (Cookie cookie : cookies) {
	            if ("access_token".equals(cookie.getName())) {
	                return cookie.getValue();
	            }
	        }
	    }
	    return ""; 
	}
	
	public boolean updateLoginToken(HttpServletRequest req,HttpServletResponse resp,MemberVO memberVO) {
		boolean result = false;
		String login = memberVO.get로그인();
		String refresh_token = getRefresh_Token(req);
		if("K".equals(login) ) {
			result = kakaoService.getKaKaoUpdateToken(resp, refresh_token);
		}else {
			result = naverService.getNaverUpdateToken(resp, refresh_token);
		}
		return result;
	}
	
	public Long logoutKaKao(String user_id) {
		return kakaoService.goKaKaoLogout(Long.parseLong(user_id));	 
	}
	
	public Long goKaKaoAccessTokenLogout(String access_token) {
		return kakaoService.goKaKaoAccessTokenLogout(access_token);
	}
	
	@Transactional
	public String MemberSeccesion(HttpServletRequest req, MemberVO member) throws Exception {
	    int memberCnt = 0;
	    int PurChaseCnt = 0; 
	    int inquireCnt = 0; 
	    int freeboardCnt = 0; 
	    String result = "";
	    if (checkPurReceipt(member.getUSER_ID())) {
	        throw new Exception("해당 아이디는 구매내역에서 아직 처리되지 않은 도서가 있습니다.");
	    } 
//	    else {
//	        PurChaseCnt = DeletePurChase(member.getUSER_ID());
//	    }
	    inquireCnt = DeleteInquire(member.getUSER_ID());
	    freeboardCnt = DeleteFreeBoard(member.getUSER_ID());
	    memberCnt = DeleteMember(member.getUSER_ID());
	    result = NaverAndKaKaoSeccesion(req,member);
	    return result;
	}


	public boolean checkPurReceipt(String value) {
		return loginInterface.checkPurReceipt(value);
	}
	
	@Transactional
	public int DeleteMember(String user_id) {
		return loginInterface.DeleteMember(user_id);
	}
	
	@Transactional
	public int DeletePurChase(String value) {
		return loginInterface.DeletePurChase(value);
	}
	
	@Transactional
	public int DeleteInquire(String value)throws Exception{
		deleteFileInquiry(value);
		return loginInterface.DeleteInquire(value);
	}
	
	@Transactional
	public int DeleteFreeBoard(String value)throws Exception{
		deleteFreeBoardFile(value);
		return loginInterface.DeleteFreeBoard(value);
	}
	
	public List<String> InquireImgList(String value){
		return loginInterface.InquireImgList(value);
	}
	
	public List<String> FreeBoardImgList(String value){
		List<String> list = new ArrayList<>();
		List<String> multimedias = loginInterface.FreeBoardImgList(value);
		if (multimedias == null) {
		   multimedias = new ArrayList<>();
		}
		multimedias = multimedias.stream().filter(multimedia -> multimedia != null && !multimedia.trim().isEmpty())
 			   .collect(Collectors.toList()); // 널이 아닌것들 혹은 비어있지 않은것들만 남김
		String multimedia = "";
		if(!multimedias.isEmpty()) {
			if(multimedias.size() > 1) {
				multimedia = String.join(",", multimedias);
			}else {
				multimedia = multimedias.get(0);
			}
		}
		
	    String[] array = multimedia.contains(",") ? multimedia.split(",") : new String[]{multimedia};
		list = Arrays.asList(array);
		return list;
	}
	
	public void deleteFreeBoardFile(String id) throws IOException {
		List<String> fileList = FreeBoardImgList(id);
		if(!fileList.isEmpty()) {
			fileList = fileList.stream().filter(fileName -> fileName != null && !fileName.trim().isEmpty())
	    			   .collect(Collectors.toList()); // 널이 아닌것들 혹은 비어있지 않은것들만 남김
			for (String fileName : fileList) {
				File preFile = new File(freeBoardPath, fileName.trim());
				if (preFile.exists()) {
					boolean deleted = preFile.delete();
					if (!deleted) {
						throw new IOException("자유게시판 이미지 파일 삭제 실패: " + preFile.getAbsolutePath());
					}
				}
			}
		}
	}
	
	public void deleteFileInquiry(String id) throws IOException { 
	    List<String> fileList = InquireImgList(id);
	    if (fileList != null && !fileList.isEmpty()) {
	    	fileList = fileList.stream().filter(fileName -> fileName != null && !fileName.trim().isEmpty())
	    			   .collect(Collectors.toList()); // 널이 아닌것들 혹은 비어있지 않은것들만 남김
	    	
	        for (String fileName : fileList) {
	            File preFile = new File(inquirePath, fileName.trim());
	            if (preFile.exists()) {
	                boolean deleted = preFile.delete();
	                if (!deleted) {
	                    throw new IOException("문의사항 이미지 파일 삭제 실패: " + preFile.getAbsolutePath());
	                }
	            }
	        }
	    }
	}

	
	public String NaverAndKaKaoSeccesion(HttpServletRequest req,MemberVO member) {
		return (member.get로그인().equals("K"))? kakaoService.goKaKaoSecession(req):naverService.goNaverSecession(req);
	}
	

}
