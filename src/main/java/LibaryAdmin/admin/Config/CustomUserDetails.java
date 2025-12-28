package LibaryAdmin.admin.Config;

import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import LibaryAdmin.admin.model.AdminUserVO;



public class CustomUserDetails implements UserDetails {

    private AdminUserVO adminUserVO;

    // AdminUserVO를 생성자에서 주입함
    public CustomUserDetails(AdminUserVO adminUserVO) {
        this.adminUserVO = adminUserVO;
    }

    public AdminUserVO getAdminUserVO() {
        return adminUserVO;
    }
    
    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        // 권한을 리스트로 변환하여 GrantedAuthority로 매핑함 왜 이런 건지 모르지만 스프링 getAuthorities 설정상 이렇게 해야된다고 구글링에나오네 ...
        return adminUserVO.get권한AsList().stream()
                .map(SimpleGrantedAuthority::new)
                .collect(Collectors.toList());
    }

    @Override
    public String getPassword() {
        // AdminUserVO에서 비밀번호 반환
        return adminUserVO.getPassword();
    }

    @Override
    public String getUsername() {
        // AdminUserVO에서 사용자명 반환
        return adminUserVO.getUsername();
    }

    @Override
    public boolean isAccountNonExpired() {
        // 계정 만료 여부 (여기서는 항상 true 반환)
        return true;
    }

    @Override
    public boolean isAccountNonLocked() {
        // 계정 잠금 여부 (여기서는 항상 true 반환)
        return true;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        // 자격 증명 만료 여부 (여기서는 항상 true 반환)
        return true;
    }

    @Override
    public boolean isEnabled() {
        // 계정 활성화 여부 (여기서는 항상 true 반환)
        return true;
    }
}


