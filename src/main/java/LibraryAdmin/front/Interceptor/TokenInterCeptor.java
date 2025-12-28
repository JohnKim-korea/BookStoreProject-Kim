package LibraryAdmin.front.Interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import LibaryAdmin.common.model.MemberVO;
import LibraryAdmin.front.service.LoginService;

@Component
public class TokenInterCeptor implements HandlerInterceptor {
	
		private final LoginService loginService;

	    public TokenInterCeptor(LoginService loginService) {
	        this.loginService = loginService;
	    }

	    @Override
	    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
	        System.out.println("인터셉터");
	        HttpSession session = request.getSession(false);
	        String url = request.getRequestURI();
	        //Object SPRING_SECURITY = (Object) session.getAttribute("SPRING_SECURITY_CONTEXT");
	        
	        if (session != null) {
	        	MemberVO memberVO = (MemberVO) session.getAttribute("member");
	            String refreshToken = loginService.getRefresh_Token(request);
	            String accessToken = loginService.getAccess_Token(request);
	            // 접근토큰의 세션유효시간을 1시간으로 잡고 세션 기본생성했을때를 1시간10분으로 잡는다 
	            // 그럴때 해당 메서드는 접근토큰이 사라질때 기본적으로 1시간 10분으로 다시 세션이 유지됨
	            if (memberVO != null && StringUtils.isNotBlank(refreshToken) && StringUtils.isBlank(accessToken)) {
	                // 토큰 갱신
	                boolean result = loginService.updateLoginToken(request, response, memberVO);
	                if (result) {
	                    session.setMaxInactiveInterval(4200);
	                	System.out.println("토큰갱신");
	                } else {
	                	System.out.println("토큰갱신 실패");
	                    handleLogout(session, memberVO);
	                	url = (url.contains("/myPage"))?"/home":url;
	    	        	response.sendRedirect(url);
	    	        	return false;
	                }
	            // else if부분 리플레쉬 토큰이 세션쿠키이므로 브라우저를 닫을때 해당 갱신토큰이 사라짐과동시에 강제로 로그아웃됨
	            } else if (StringUtils.isBlank(refreshToken)) { //memberVO == null || 
	            	if(memberVO != null) {
	            		System.out.println("리플레쉬 토큰이 사라짐");
	            		handleLogout(session, memberVO);
	            		url = (url.contains("/myPage"))?"/home":url;
	    	        	response.sendRedirect(url);
	    	        	return false;
	            	}
	            }
	        }else {
	        	if(url.contains("/myPage")) {
	        		
	        		String accessToken = loginService.getAccess_Token(request);
	        		handleAccessTokenLogout(accessToken);
	        		url = "/home";
	        		response.sendRedirect("/home");
	        		return false;
	        	}
	        }
	        return true;
	    }

	    private void handleLogout(HttpSession session, MemberVO memberVO) {
	        if (memberVO != null && "K".equals(memberVO.get로그인())) {
	            loginService.logoutKaKao(memberVO.getUSER_ID());
	        }
	        session.removeAttribute("member");
	    }
	    
	    private void handleAccessTokenLogout(String accessToken) {
	        if (accessToken != "") {
	            loginService.goKaKaoAccessTokenLogout(accessToken);
	        }
	    }


}
