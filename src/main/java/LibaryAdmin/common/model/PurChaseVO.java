package LibaryAdmin.common.model;

import java.sql.Timestamp;

import LibaryAdmin.admin.model.BaseSearchVO;
import lombok.Data;

@Data
public class PurChaseVO extends BaseSearchVO{
    private String P_ID ; 			// 고유 PK 
    private String BOOK_ID; 		// 구매한 책 아이디
    private String BOOK_TITLE; 		// 구매한 책 이름
    private String P_IMGNAME;		// 구매한 이미지이름	
    private String P_ISBN;			// 구매한책 시리얼 넘버 
    private String USER_ID; 		// 구매한 사용자 아이디
    private Timestamp P_DATE;   	// 구매한 날짜
    private int P_SIZE;				// 구매 수량	
    private String RECEIPT;			// 구매 접수 여부
    private String PROBLEM; 		// 문제 원인 : 구매 여부가 P일때
    private String 이름;				// 구매자 이름
    private String ADDRESS;			// 회원 주소
    private int 총가격;				// 구매 가격 합산
    private String 전화번호;			// 구매자 전화번호
    private Timestamp 처리완료;	    // 사용자 접수여부 완료시 바뀌는 수정일시
    private String 구매방식;			// 구매방식(카카오페이,네이버페이)
    private String TID;				// 카카오페이에 필요한 구매고유 번호(환불에 쓰임)
}
