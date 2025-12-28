<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>    
    
<div class="container">
    <div class="widget-box border mx-auto width-custom">
        <div class="widget-title d-flex justify-content-between align-items-center">
            <span>자유게시판 상세보기</span>
            <button id="toggleBtn1" class="btn btn-link" data-toggle="collapse" data-target="#widgetBody1" aria-expanded="true" aria-controls="widgetBody1">
                <i class="fas fa-chevron-up"></i>
            </button>
        </div>
        
        <div id="widgetBody1" class="collapse show">
            <div class="widget-content">
                <div class="clearfix text-center">
                  <!--   <div class="container"> -->
					    <!-- 제목 -->
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="TITLE">제목 :</label>
					        <div class="col-5">					            
					            ${item['TITLE']}
					        </div>
					    </div>
					
					    <!-- 작성자와 조회수 -->
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="author">작성자 :</label>
					        <div class="col-3">					            
					            ${item['이름']}
					        </div>
					        <label class="col-2 col-form-label" for="views">조회수 :</label>
					        <div class="col-3">					            
					            ${item['조회수']}명
					        </div>
					    </div>
					
					    <!-- 등록일과 수정일 -->
					    <div class="form-group row align-items-center">
					        <label class="col-2 col-form-label" for="createdDate">등록일 :</label>
					        <div class="col-3">
					            <fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd"/>
					        </div>
					        <label class="col-2 col-form-label" for="modifiedDate">수정일 :</label>
					        <div class="col-3">
					            <fmt:formatDate value="${item['수정일']}" pattern="yyyy-MM-dd"/>
					        </div>
					    </div>
					
					    <!-- 내용 -->
					    <div class="form-group row">
					        <label class="col-2 col-form-label" for="CONTENT">내용 :</label>
					        <div class="col-20">
					            ${item['CONTENT']}
					        </div>
					    </div>
					<!-- </div> -->
										                    
                    <button type="button" class="btn btn-secondary mt-3" onclick="window.close();">닫기</button>
                </div>
            </div>
        </div>
    </div>
</div>
