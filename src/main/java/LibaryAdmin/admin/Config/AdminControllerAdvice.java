package LibaryAdmin.admin.Config;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.service.AdminLogService;

@ControllerAdvice(basePackages = "LibaryAdmin.admin.Controller")  // 특정 패키지에 모든 컨트롤러에 적용됨 공통된 모델사용임
public class AdminControllerAdvice {

	@ModelAttribute("adminUserVO")
	public AdminUserVO getAdminUserVO() {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		
		if (authentication == null || !(authentication.getPrincipal() instanceof UserDetails)) {
			return null;
		}
		return AdminUserVO.getCurrentAdminUser();
	}
	
}