package LibaryAdmin.admin.model;

import java.sql.Timestamp;
import java.util.Arrays;
import java.util.List;

import org.apache.ibatis.type.Alias;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;

import LibaryAdmin.admin.Config.CustomUserDetails;
import lombok.Data;

@Data
@Alias("AdminUserVO")
public class AdminUserVO extends BaseSearchVO{
    
	private String username;
    private String password;
    private String email;
    private String 전화번호;
    private String 권한;
    private Timestamp 등록일;
    private Timestamp 수정일;
    private String name;

    // 현재 사용자 정보를 AdminUserVO로 가져오는 메서드
    public static AdminUserVO getCurrentAdminUser() {
        UserDetails userDetails = (UserDetails) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
            
        CustomUserDetails customUserDetails = (CustomUserDetails) userDetails;

        return customUserDetails.getAdminUserVO();
    }
    
    //CustomUserDetails 때문에 필요
    public List<String> get권한AsList() {
        return Arrays.asList(권한.split(","));
    }

}

