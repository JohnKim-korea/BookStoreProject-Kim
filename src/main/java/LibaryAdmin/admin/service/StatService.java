package LibaryAdmin.admin.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import LibaryAdmin.admin.depository.StatMapper;
import LibaryAdmin.admin.model.BaseSearchVO;

@Service
public class StatService {
	
	@Autowired
	StatMapper statMapper;
	
	public int getStoreStatCount() {
		return statMapper.getStoreStatCount();
	}
	
	public List<Map<String,Object>> getStoreStat(BaseSearchVO vo){
		return statMapper.getStoreStat(vo);
	}

}
