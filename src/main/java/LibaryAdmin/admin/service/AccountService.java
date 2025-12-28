package LibaryAdmin.admin.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import LibaryAdmin.admin.depository.AccountMapper;
import LibaryAdmin.admin.depository.AdminLogMapper;
import LibaryAdmin.admin.model.AdminLogVO;
import LibaryAdmin.admin.model.AdminUserVO;
import LibaryAdmin.admin.model.BaseSearchVO;

@Service
public class AccountService {
	
	@Autowired
	AccountMapper accountMapper;
	
	@Autowired
	AdminLogMapper adminLogMapper;
	
	public List<AdminUserVO> getAccountList(BaseSearchVO vo){
		return accountMapper.getAccountList(vo);
	}
	
	public int totalCountByAccount(BaseSearchVO vo){
		return accountMapper.totalCountByAccount(vo);
	}
	
	@Transactional
	public int deleteByReady(String[] ids,String username)throws Exception { // 로그인한 계정은 삭제 할수 없도록 하는거 보류
		int deleteCount = 0;
		for(String id : ids) {
			if("admin".equals(id) || id.equals(username)) {
				throw new Exception(id +" 시스템계정은 삭제할수 없습니다.");
			}
			deleteCount += deleteByAccount(id);
		}
		return deleteCount;
	}
	
	public int deleteByAccount(String id){
		return accountMapper.deleteByAccount(id);
	}
	
	@Transactional
	public int insertByAccount(AdminUserVO vo) {
		return accountMapper.insertByAccount(vo);
	}
	
	@Transactional
	public int updateByAccount(AdminUserVO vo) {
		return accountMapper.updateByAccount(vo);
	}
	
	@Transactional
	public int updateByPassword(Map<String,String> map) {
		return accountMapper.updateByPassword(map);
	}
	
}
