package LibraryAdmin.front.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import LibaryAdmin.front.depository.StatInterface;

@Service("StatServiceFront")
public class StatService {

	@Autowired
	StatInterface statInterface;
	
	public List<Map<String,String>>getGroupStoreStat(){
		return statInterface.getGroupStoreStat();
	}
	
	public int getStoreStatCount() {
		return statInterface.getStoreStatCount();
	}
	
}
