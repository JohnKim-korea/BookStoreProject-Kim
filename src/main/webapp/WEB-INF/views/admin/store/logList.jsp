<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script type="text/javascript">
$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $('#gubun').val("${searchVO['gubun']}").prop('selected',true);
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
});

function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#gubun').val("");
    $('#searchForm').submit();
}

function _goDeleteByMulti(ids) {
    var url = "/admin/store/deleteByAdminLog";
    goDeleteByMulti(ids, url);
}

function _excelDownload(ids){
	var url = "/admin/store/logExcelDownload";
	excelDownload(ids,url);
}
</script>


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
					<form id="searchForm" action="/admin/store/logList" method="get" class="form-inline">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					     
					     <div class="form-group col mb-2">	
					     	<label class=" col-form-label mr-2">성공여부 :</label>
					     	<select id="gubun" name="gubun" style="width: 7%;">
					     		<option value="">전체</option>
					     		<option value="y">성공</option>
					     		<option value="n">실패</option>
					     	</select>
					     </div>
					    
					    <div class="form-group mr-2" style="width: 15%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="이름">이름</option>
					            <option value="액션">액션</option>
					            <option value="권한">권한</option>
					            <option value="위치">위치</option>
					            <option value="내용">내용</option>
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
		<button class="btn btn-danger btn-sm" onclick="deleteByMulti()">선택삭제</button>
		
		<div class="float-right">
			<button id="excel" class="btn btn-info btn-sm" onclick="excelDownloadMulti()">
			    <i class="fas fa-file-excel"></i> 엑셀다운로드
			</button>
		</div>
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
			<!--이름, 액션, 권한, 위치, 등록일, 내용, 성공여부 -->
		<div id="widgetBody2" class="collapse show">
			<div class="widget-content mh-300">
				<div class="clearfix">
						<!-- 테이블 시작 -->
						<table class="table table-striped table-bordered">
							<thead>
								<tr>
									<th class="col-md-0.5">#</th>
									<th class="col-md-0.5"style="white-space: nowrap;">번호</th>
									<th class="col-md-2">이름</th>
									<th class="col-md-2">액션</th>
									<th class="col-md-2">권한</th>
									<th class="col-md-1">위치</th>
									<th class="col-md-1.5">내용</th>
									<th class="col-md-1.5">등록일</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr style="white-space: nowrap;">
										<td class="data-checkbox"><input type="checkbox" value="${item['pk_num']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<th>${item['이름']}</th> 
										<td>${item['액션']}</td>
										<td>
											  <c:choose>
								              	<c:when test="${'ROLE_시스템관리자' eq item['권한']}">
								              		시스템관리자
								              	</c:when>
								              	<c:when test="${'ROLE_일반관리자' eq item['권한']}">
								              		일반관리자
								              	</c:when>
								              	<c:otherwise>기타</c:otherwise>
								              </c:choose>	        
										</td>
										<td>${item['위치']}</td>
										<td>${item['내용']}</td>
										<td><fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd HH시mm분ss초" /></td><!-- yyyy-MM-dd HH:mm:ss -->									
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


