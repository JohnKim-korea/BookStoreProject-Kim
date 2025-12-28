package LibaryAdmin.admin.Config;

import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;

public class CustomAuthenticationFailureHandler implements AuthenticationFailureHandler {

    @Override
    public void onAuthenticationFailure(HttpServletRequest request, HttpServletResponse response,
                                        AuthenticationException exception) throws IOException {
        String message;
        
        // 오류 메시지를 설정
        if ("Bad credentials".equals(exception.getMessage())) {
            message = URLEncoder.encode("아이디 혹은 비밀번호가 잘못되었습니다.", "UTF-8");
        } else {
            message = URLEncoder.encode("인증에 실패하였습니다. " + exception.getMessage(), "UTF-8");
        }

        response.sendRedirect("/admin/login?error=true&message=" + message);
    }
}



//public class CustomAuthenticationFailureHandler implements AuthenticationFailureHandler {
//
//	@Override
//	public void onAuthenticationFailure(HttpServletRequest request, HttpServletResponse response,
//			AuthenticationException exception) throws IOException {
//		String message = "";
//		if("Bad credentials".equals(exception.getMessage())) {
//			message = URLEncoder.encode("아이디 혹은 비밀번호가 잘못되었습니다.", "UTF-8");
//		}else {
//			message = URLEncoder.encode(exception.getMessage(), "UTF-8");
//		}
//		response.sendRedirect("/admin/login?error=true&message=" + message);
//	}
//}
