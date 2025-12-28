<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<script type="text/javascript">

$(document).ready(function() {
    $("#pageUnit").val("${searchVO['pageUnit']}");
    $("#q").val("${searchVO['q']}");
    $('#gubun').val("${searchVO['gubun']}").prop('selected',true); // 대분류
    $('#gubun5').val("${searchVO['gubun5']}").prop('selected',true); // 추천도서
    $("#qw").val("${searchVO['qw']}").prop('selected', true);
    
 	var gubun_s = "${searchVO['gubun']}"
    var gubun2_s = "${searchVO['gubun2']}";
    var gubun3_s = "${searchVO['gubun3']}"
    
    $("#gubun").change(function() { // 처음 대분류를 바꿨을때
    	var gubun = $(this).val();
    	if(gubun == ""){
    		$("#gubun2").prop("disabled", true);
    		$("#gubun3").prop("disabled", true);
    	}else{
    		$("#gubun2").prop("disabled", false);	
    		$("#gubun3").prop("disabled", false);
    	}
        getGubun2List(gubun);
        $("#gubun3").empty();
        $("#gubun2").change(function() {
        	$("#gubun3").prop("disabled", false);
        	var gubun2 = $(this).val();
            getGubun3List(gubun,gubun2);
        });     
    });
    
    $("#gubun2").change(function() { // 중분류만 바꿨을때
    	$("#gubun3").prop("disabled", false);
    	var gubun = $("#gubun").val();
    	var gubun2 = $(this).val();
        getGubun3List(gubun,gubun2);
    });     
    
    if(gubun_s != null && gubun_s != ""){
    	$("#gubun2").prop("disabled", false);
    	getGubun2List(gubun_s);       
    }else{
    	$("#gubun2").prop("disabled", true);
    }
    
    if(gubun_s != null && gubun_s != "" && gubun2_s != null && gubun2_s != ""){
    	$("#gubun3").prop("disabled", false);
    	getGubun3List(gubun_s,gubun2_s);       
    }else{
    	$("#gubun3").prop("disabled", true);
    }
    
});


function allSubmit(){
    $("input[name='pageUnit']").val('10');
    $('#qw').val("");
    $('#q').val("");
    $('#gubun').val("");
    $('#gubun2').val("");
    $('#gubun3').val("");
    $('#gubun5').val("");
    $('#searchForm').submit();
}

function getGubun2List(gubun) {
    $.ajax({
        type: "GET",
        url: "/admin/store/getGubun2List",
        data: { gubun: gubun },
        dataType: "json",
        success: function(data) {
        	var html = "";
            html += '<option value="">전체</option>';
            for (var i = 0; i < data.length; i++) {
                html += '<option value="' + data[i] + '">' + data[i] + '</option>';
            }
            $("#gubun2").empty();
            $("#gubun2").html(html);
            $("#gubun2").val("${searchVO['gubun2']}");
        },
        error: function(xhr, status, error) {       
            console.log(xhr.status + " : " + status + " : " + error);
        }
    });
}
	
	
function getGubun3List(gubun,gubun2) {
    $.ajax({
        type: "GET",
        url: "/admin/store/getGubun3List",
        data: { gubun: gubun,
        		gubun2: gubun2
        },
        dataType: "json",
        success: function(data) {
        	var html = "";
            html += '<option value="">전체</option>';
            for (var i = 0; i < data.length; i++) {
                html += '<option value="' + data[i] + '">' + data[i] + '</option>';           
            }
            
            $("#gubun3").empty();
            $("#gubun3").html(html);
            $("#gubun3").val("${searchVO['gubun3']}");
        },
        error: function(xhr, status, error) {       
        	 console.log(xhr.status + " : " + status + " : " + error);
        }
    });
}	


function _goDeleteByMulti(ids) {
    var url = "/admin/store/deleteByBooks";
    goDeleteByMulti(ids, url);
}

function goDelete(id){
	var url = "/admin/store/deleteOneByBook"
	goDeleteByOne(id,url);
}

function BookAdd(mode,id){
	var url = "/admin/store/bookWrite?mode="+mode;
	if(id){
		 url += "&id=" +id;
	}
	window.open(url, "도서(등록,수정)", "width=800,height=700,left=100,top=100,resizable=yes,scrollbars=yes");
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
					<form id="searchForm" action="/admin/store/bookInfo" method="get" class="form-inline">
					    <input type="hidden" name="pageUnit" value="${searchVO['pageUnit']}">
					 
					     <div class="form-group col mb-2">	
					     	<label class=" col-form-label mr-2"><i class="fas fa-book mr-2"></i> 대분류 :</label>
					     	<select class="mr-3" id="gubun" name="gubun" style="width: 8%;">
							    <option value="">전체</option>
							    <c:forEach items="${gubunList}" var="gubun">
						            <option value="${gubun}">${gubun}</option>
						        </c:forEach>
							</select>
					     	
					     	<label class=" col-form-label mr-2"><i class="fas fa-book-open mr-2"></i> 중분류 :</label>
					     	<select class="mr-3" id="gubun2" name="gubun2" style="width: 10%;" disabled="disabled"></select>
					     	
					     	<label class=" col-form-label mr-2"><i class="fas fa-list-alt mr-2"></i> 세분류 :</label>
					     	<select class="mr-3" id="gubun3" name="gubun3" style="width: 10%;" disabled="disabled"></select>
					     	
					     	<label class="col-form-label mr-2"><i class="fas fa-thumbs-up mr-2"></i> 추천도서 :</label>
							<select class="mr-3" id="gubun5" name="gubun5" style="width: 10%;">
							    <option value="">전체</option>
							    <option value="y">인기</option>
							    <option value="n">일반</option>
							</select>
					     </div>
					     
					    <div class="form-group mr-2 ml-2" style="width: 16%;">				       
					        <select id="qw" name="qw">
					        	<option value="">전체</option>
					            <option value="TITLE">제목</option>
					            <option value="AUTHOR">저자</option>
					            <option value="PUBLISHER">출판사</option>
					            <option value="ISBN">시리얼넘버</option>
					            <option value="DESCRIPTION">도서내용</option>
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
		<button class="btn btn-primary btn-sm" onclick="BookAdd('new','')">도서등록</button>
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
									<th class="col-md-3">제목</th>
									<th class="col-md-2">저자</th>
									<th class="col-md-2">출판사</th>
									<th class="col-md-1.5">등록일</th>
									<th class="col-md-1.5">출판일</th>
									<th class="col-md-0.5">관리</th>
								</tr>
							</thead>
							<tbody>
													
								<c:if test="${not empty dataList}">
								<c:forEach var="item" items="${dataList}" varStatus="rowStatus">
									<tr>
										<td class="data-checkbox"><input type="checkbox" value="${item['BOOK_ID']}"> </td>									
										<td class="text-center">${item['rnum']}</td>
										<td>${item['TITLE']}</td> 
										<td>${item['AUTHOR']}</td>
										<td>${item['PUBLISHER']}</td>
										<td><fmt:formatDate value="${item['등록일']}" pattern="yyyy-MM-dd" /></td>
										<td><fmt:formatDate value="${item['PUB_DATE']}" pattern="yyyy-MM-dd" /></td>
										<td style="white-space: nowrap;">
											<button class="btn btn-sm btn-navy mr-1" onclick="BookAdd('modify','${item['BOOK_ID']}')">수정</button>
											<button class="btn btn-sm btn-danger" onclick="goDelete('${item['BOOK_ID']}')">삭제</button>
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