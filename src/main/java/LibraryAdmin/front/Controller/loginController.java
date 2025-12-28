package LibraryAdmin.front.Controller;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.Map;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import LibaryAdmin.admin.model.BaseSearchVO;
import LibaryAdmin.common.model.MemberVO;
import LibraryAdmin.front.service.KaKaoService;
import LibraryAdmin.front.service.LoginService;
import LibraryAdmin.front.service.NaverService;

@Controller
@RequestMapping("/login")
public class loginController {
	
	@Autowired
	NaverService naverService;
	
	@Autowired
	KaKaoService kakaoService;
	
	@Autowired
	LoginService loginService;
	
	@RequestMapping(value = "/loginInfo", method = RequestMethod.GET)
	public String LoginInfo(Model model,@ModelAttribute("searchVO") BaseSearchVO vo) {
		return "front.loginInfo";
	}
	
	@RequestMapping(value = "/myPage/myhome", method=RequestMethod.GET)
	public String MyPageHome(HttpServletRequest request,Model model,HttpSession session) {
		MemberVO member = (MemberVO) session.getAttribute("member");
		model.addAttribute("memberVO", member);
		return "front.myPage";
	}
	
	@RequestMapping(value = "/myPage/myUpdate", method=RequestMethod.POST)
	public String MyPageHomePost(RedirectAttributes redirectAttributes,@ModelAttribute("memberVO") MemberVO memberVO,HttpSession session) {
		int cnt = 0;
		cnt = loginService.UpdateMember(memberVO);
		String message = (cnt > 0) ? "수정이 완료되었습니다.":"수정하는 과정에서 오류가 발생했습니다.";
		redirectAttributes.addFlashAttribute("message", message);
		MemberVO newMember = loginService.SelectOneMember(memberVO.getUSER_ID());
		session.setAttribute("member", newMember); // 세션 갈아치우기
		return "redirect:/login/myPage/myhome";
	}
	
	@RequestMapping(value = "/Seccesion",method = RequestMethod.POST)
	public String Seccesion(HttpServletRequest req,HttpSession session, RedirectAttributes redirectAttributes) {
		MemberVO member = (MemberVO) session.getAttribute("member");
		String result;
		try {
			result = loginService.MemberSeccesion(req, member);
			redirectAttributes.addFlashAttribute("message", result);
			session.removeAttribute("member");
		} catch (Exception ex) {
			redirectAttributes.addFlashAttribute("message", ex.getMessage());
		}
		return "redirect:/home";
	}
	
	//로그인으로 가는 문 역활 
	@RequestMapping(value = "/loginProcess", method = RequestMethod.GET)
	public String loginProcess(@RequestParam(value = "login") String login, HttpServletRequest request, HttpServletResponse response,
							   RedirectAttributes redirectAttributes) {
	    String url = "/";
	    if ("N".equals(login)) {
	        url = naverService.naverConnect(login);
	        return "redirect:"+url;
	    } else if ("K".equals(login)) {
	        url = kakaoService.KaKaoLoginConnect(login);
	        return "redirect:"+url;
	    } else {
	        redirectAttributes.addFlashAttribute("message", "유효하지 않은 로그인 타입: " + login);
	        return "redirect:/home";
	    }
	}

	// 회원가입페이지, 로그인처리 페이지
	@RequestMapping(value = "/regist", method = RequestMethod.GET)
	public String MemberRegist(Model model, HttpServletResponse response, HttpServletRequest request,
							   RedirectAttributes redirectAttributes,
	                           @RequestParam(value = "login", required = true) String login,
	                           @RequestParam(value = "code", required = false) String code,
	                           @RequestParam(value = "state", required = false) String state,
	                           @RequestParam(value = "error", required = false) String error,
	                           @RequestParam(value = "error_description", required = false) String error_description) {
	    MemberVO memberVO = new MemberVO();
	    HttpSession session = request.getSession();
	    
	    // 로그인 인증 실패시 에러 메세지가 뜨게 만듬
	    if(StringUtils.isNotBlank(error) && StringUtils.isNotBlank(error_description)) {
	    	redirectAttributes.addFlashAttribute("message", error_description);
	    	return "redirect:/home";
	    }
	    
	    if ("N".equals(login)) { 
	        Map<String, Object> resultMap = naverService.naverRegistReady(code, state);
	        String access_token = (String) resultMap.get("access_token");
	      //  String expires_in = (String) resultMap.get("expires_in");
	        String refresh_token = (String) resultMap.get("refresh_token");
	        String token_type = (String) resultMap.get("token_type");

	        if (StringUtils.isNotBlank(access_token) && StringUtils.isNotBlank(refresh_token)) {                
	            Map<String, Object> userInfo = naverService.getNaverUserInfo(access_token, token_type);
	            String user_id = (String) userInfo.get("id");
	            MemberVO member = loginService.SelectOneMember(user_id);
	            
	            if (member != null) {
	            	 // 회원 정보 있음: 세션 및 쿠키 설정
	                session.setAttribute("member", member);
//	 	           int sessionTimeout = 3600;
//	 	           session.setMaxInactiveInterval(sessionTimeout);
	                loginService.setTokenCookie(response, access_token, refresh_token);
	                return "redirect:/home";
	            }
	            
	            String email = (String) userInfo.get("email");
	            memberVO.setUSER_ID(user_id);
	            memberVO.setEMAIL(email);
	        } else {
	        	redirectAttributes.addFlashAttribute("message","네이버인증 실패 하였습니다.");
	            return "redirect:/home";
	        }
	    } else {
	       Map<String,Object> dataMap = kakaoService.KaKaoRegistReady(code, state, login);
	       String accessToken = (String) dataMap.get("access_token");
	       String tokenType = (String) dataMap.get("token_type");
	       Map<String,Object> userInfo = kakaoService.getKaKaoUserInfo(accessToken, tokenType);
	       Long user_id = (Long) userInfo.get("id");
	       String email = (String) userInfo.get("email");
//	       int expiresIn = (int) dataMap.get("expires_in");
//	       int refreshTokenExpiresIn = (int) dataMap.get("refresh_token_expires_in");
	       MemberVO member = loginService.SelectOneMember(Long.toString(user_id) );
	       String refreshToken = (String) dataMap.get("refresh_token");
	       
	       if(member != null) {
               session.setAttribute("member", member);
//	           int sessionTimeout = 3600;
//	           session.setMaxInactiveInterval(sessionTimeout);
               loginService.setTokenCookie(response, accessToken,refreshToken);
               return "redirect:/home";
	       }
	       
	       Map<String,Object> addressMap = kakaoService.getKaKaoAddress(user_id);
	       String baseAddress = (String) addressMap.get("base_address");
	       String detailAddress = (String) addressMap.get("detail_address");
	       String zoneNumber = (String) addressMap.get("zone_number");
	       String fullAddress = (zoneNumber != null ? "[" + zoneNumber + "] " : "") +
			                    (baseAddress != null ? baseAddress : "") +
			                    (detailAddress != null ? " " + detailAddress : "");
	       
	       memberVO.setADDRESS(fullAddress);
	       memberVO.setEMAIL(email);
	       memberVO.setUSER_ID(Long.toString(user_id));
	    }
	    memberVO.set로그인(login);
	    model.addAttribute("memberVO", memberVO);
	    return "front.regist";
	}

	// 회원가입페이지
	@RequestMapping(value = "/regist", method = RequestMethod.POST)
	public String MemberRegistPost(Model model, HttpServletResponse response, HttpServletRequest request,
								   RedirectAttributes redirectAttributes, @ModelAttribute("memberVO")MemberVO member) {
		int cnt = 0;
		try {
			cnt = loginService.RegistMember(member);
			if(cnt > 0) {
				redirectAttributes.addFlashAttribute("message","환영합니다. 회원가입을 완료하였습니다.");
			}else {
				redirectAttributes.addFlashAttribute("message","회원가입에 실패하였습니다.");
			}
			
		}catch(Exception ex) {
			redirectAttributes.addFlashAttribute("message",ex.getMessage());
		}
		
		return "redirect:/home";
	}
	 
	@RequestMapping(value = "/logout", method = RequestMethod.POST)
	public String MemberLogout(HttpServletResponse response, HttpServletRequest request,
	                           @RequestParam("url") String url, RedirectAttributes redirectAttributes) 
	                           throws UnsupportedEncodingException {
		//String encodedUrl = URLEncoder.encode(url, "UTF-8"); // 언젠가 필요할지도 모름
		url = (url.contains("/myPage")) ? "/home" : url;

	    HttpSession session = request.getSession(false);
	    MemberVO member = (MemberVO) session.getAttribute("member");
	    
	    if (member == null) {
	        redirectAttributes.addFlashAttribute("message", "로그아웃 정보가 없습니다.");
	        return "redirect:/home";
	    }

	    Long logout_id = null;

	    // 카카오 로그아웃
	    if ("K".equals(member.get로그인())) {
	        try {
	            logout_id = kakaoService.goKaKaoLogout(Long.parseLong(member.getUSER_ID()));
	        } catch (NumberFormatException e) {
	            redirectAttributes.addFlashAttribute("message", e.getMessage());
	            return "redirect:/home"; 
	        }

	        if (logout_id == null) {
	            redirectAttributes.addFlashAttribute("message", "카카오 로그아웃 과정에 오류가 발생하였습니다.");
	            return "redirect:/home"; 
	        }
	    } // 네이버는 따로 로그아웃 API가 없다.

	    // 세션 및 쿠키 제거
	    if (session != null) {
	        session.removeAttribute("member");
	        //session.invalidate();
	    }
	    Cookie[] cookies = request.getCookies();
	    if (cookies != null) {
	        for (Cookie cookie : cookies) {
	            if ("access_token".equals(cookie.getName()) || "refresh_token".equals(cookie.getName())) {
	                cookie.setValue(null);
	                cookie.setPath("/");
	                cookie.setMaxAge(0);
	                response.addCookie(cookie);
	            }
	        }
	    }
	    return "redirect:" + url;
	}

	
	
}
