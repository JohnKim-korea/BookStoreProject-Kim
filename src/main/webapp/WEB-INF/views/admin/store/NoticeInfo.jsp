<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script type="text/javascript">

$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $('#gubun5').val("${searchVO['gubun5']}").prop('selected',true); // 활성화
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
    
        
});


function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#gubun5').val("");
    $('#searchForm').submit();
}


function _goDeleteByMulti(ids) {
    var url = "/admin/store/deleteByNotice";
    goDeleteByMulti(ids, url);
}

function NoticeWrite(mode,id){
	var url = "/admin/store/noticeWrite?mode="+mode;
	if(id){
		 url += "&id=" +id;
	}
	window.open(url, "공지사항(등록,수정)", "width=800,height=700,left=100,top=100,resizable=yes,scrollbars=yes");
}

</script>


<!-- 공지사항 -->
<div class="container">
	<div class="widget-box border mx-auto width-custom">
		<div class="widget-title d-flex justify-content-between align-items-center">
			<span>검색 조건</span>
			<button id="toggleBtn1" class="btn btn-link" data-toggle="collapse"
				data-target="#widgetBody1" aria-expanded="true"
				aria-controls="widgetBody1">
				<i class="fas fa-chevron-up"></i>
			</button>
		</div>	
	
		<div id="widgetBody1" class="collapse show">
			<div class="widget-content">
				<div class="clearfix text-center">
					<form id="searchForm" action="/admin/store/noticeInfo" method="get" class="form-inline">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					 
					     <div class="form-group col mb-2">	
					     	<label class=" col-form-label mr-2"><i class="fas fa-power-off mr-2"></i> 활성화 :</label>
					     	<select class="mr-3" id="gubun5" name="gubun5" style="width: 8%;">
							    <option value="">전체</option>
							  	<option value="y">활성화</option>
							  	<option value="n">비활성화</option>
							</select>
					     </div>
					     
					    <div class="form-group mr-2 ml-2" style="width: 16%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="TITLE">제목</option>
					            <option value="CONTENT">내용</option>
					            <option value="저자">저자</option>
					        </select>
					    </div>
						
						<div class="form-group mr-2" style="width: 40%;">				     
						    <input type="text" class="form-control searchText mr-2" id="q" name="q" placeholder="검색어 입력">
						</div>
				
						<button type="submit" class="btn btn-primary mr-2">검색</button>
						<button onclick="allSubmit()" class="btn btn-white-blue">전체목록</button>
					</form>				
				</div>
			</div>
		</div>
	</div>
	<!-- 사이드 버튼 -->
	<div class="sideButton mr-2" >
		<button id = "selectAll" class="btn btn-primary btn-sm" onclick="allCheck()">전체선택</button>
		<button class="btn btn-primary btn-sm" onclick="allNotCheck()">전체해제</button>
		<button class="btn btn-primary btn-sm" onclick="NoticeWrite('new','')">공지사항등록</button>
		<button class="btn btn-danger btn-sm" onclick="deleteByMulti()">선택삭제</button>
	</div>
	
	<div class="widget-box border mx-auto width-custom">
		<div
			class="widget-title d-flex justify-content-between align-items-center">
			<span>검색 목록</span>
			<div class = "data-count col-10" >건수: (${totalCount}건)</div>		
			<select class="float-right" id="pageUnit" name="pageUnit">
				<option>5</option>
				<option>10</option>
				<option>20</option>
				<option>50</option>
				<option>100</option>
			</select>
			<button id="toggleBtn2" class="btn btn-link" data-toggle="collapse"
				data-target="#widgetBody2" aria-expanded="true"
				aria-controls="widgetBody2">
				<i class="fas fa-chevron-up"></i>
			</button>
		</div>
			
		<div id="widgetBody2" class="collapse show">
			<div class="widget-content mh-300">
				<div class="clearfix">
						<!-- 테이블 시작 -->
						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th class="col-md-0.5">#</th>
									<th class="col-md-0.5"style="white-space: nowrap;">번호</th>
									<th class="col-md-2">제목</th>
									<th class="col-md-2">저자</th>
									<th class="col-md-3">내용</th>
									<th class="col-md-1.5">등록일</th>
									<th class="col-md-1.5">수정일</th>
									<th class="col-md-0.5">관리</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr>
										<td class="data-checkbox"><input type="checkbox" value="${item['ID']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<td>${item['TITLE']}</td> 
										<td>${item['저자']}</td>
										<td style=" width: 265px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; display: block;">
											${item['CONTENT']}
										</td>
										<td style=" white-space: nowrap;"><fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd" /></td>
										<td style=" white-space: nowrap;"><fmt:formatDate value="${item['수정일']}" pattern="yyyy-MM-dd" /></td>
										<td style="white-space: nowrap;">
											<button class="btn btn-sm btn-navy mr-1" onclick="NoticeWrite('modify','${item['ID']}')">수정</button>
										</td>								
									</tr>
								</c:forEach>
								</c:if>
								<c:if test="${empty dataList}">
								    <tr>
								        <td colspan="8">데이터가 없습니다.</td>
								    </tr>
								</c:if>
							</tbody>
						</table>
						<!-- 테이블 끝 -->
						<div class="pagination">
							${pageing}
						</div>
										
						<div class="float-right">
					        <input class="text-center" type="text" id="goToPage" value="${searchVO['page']}" size="3" /> /${searchVO['totalPage']}
					    </div> 
				</div>
			</div>
		</div>
	</div>
</div>