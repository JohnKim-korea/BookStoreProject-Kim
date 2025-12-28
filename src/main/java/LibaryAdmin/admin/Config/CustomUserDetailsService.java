package LibaryAdmin.admin.Config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import LibaryAdmin.admin.model.AdminUserVO;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class CustomUserDetailsService implements UserDetailsService {

	 private JdbcTemplate jdbcTemplate;

    
    @Autowired
    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }


    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
      //  System.out.println("Loading user by username: " + username);
        
        String userQuery = "SELECT username, password, email, 전화번호, 권한, 등록일, 수정일, name FROM 사용자계정_어드민 WHERE username = ?";
        AdminUserVO adminUserVO = jdbcTemplate.queryForObject(userQuery, new Object[]{username}, (rs, rowNum) -> {
            AdminUserVO vo = new AdminUserVO();
            vo.setUsername(rs.getString("username"));
            vo.setPassword(rs.getString("password"));
            vo.setEmail(rs.getString("email"));
            vo.set전화번호(rs.getString("전화번호"));
            vo.set권한(rs.getString("권한"));
            vo.set등록일(rs.getTimestamp("등록일"));
            vo.set수정일(rs.getTimestamp("수정일"));
            vo.setName(rs.getString("name"));
            return vo;
        });

        if (adminUserVO == null) {
            throw new UsernameNotFoundException("사용자를 찾을 수 없습니다: " + username);
        }

        return new CustomUserDetails(adminUserVO);
    }
}

