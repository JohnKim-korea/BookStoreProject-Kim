package LibaryAdmin.common.model;

import java.sql.Date;
import java.sql.Timestamp;

import org.apache.ibatis.type.Alias;
import org.springframework.web.multipart.MultipartFile;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
@Alias("BooksVO")
public class BooksVO extends BaseSearchVO { 
    private int BOOK_ID;              // 고유 ID
    private String TITLE;             // 도서 제목
    private String AUTHOR;            // 저자
    private String PUBLISHER;         // 출판사
    private Date PUB_DATE;   	  	  // 출판일
    private String ISBN;              // ISBN 번호
    private int PRICE;                // 가격
    private String DESCRIPTION;       // 도서 설명
    private String gubun;             // 도서 구분 1
    private String gubun2;            // 도서 구분 2
    private String gubun3;            // 도서 구분 3
    private String 이미지;      	  	  // 이미지 이름
    private Timestamp 등록일;     	  // 등록일
    private Timestamp 수정일;     	  // 수정일
    private int SEQ;                  // 순서
    private int 수량;                  // 수량
    private String IMGNAME;			  // 저장될 이미지 이름
    private String 추천;				  // 추천도서
    
}

//BaseSearchVO 는 나중에 common.model로 옮겨야하는데 실수로 admin.model로 감