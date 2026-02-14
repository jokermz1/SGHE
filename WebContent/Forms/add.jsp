<%@page import="dao.UseryDao"%>
<jsp:useBean id="user" class="model.User"></jsp:useBean>
<jsp:setProperty property="*" name="user"/>

<%
	int i=UseryDao.addUser(user);
	if(i>0){
		response.sendRedirect("./tables.jsp");
	}else{
		response.sendRedirect("./error.jsp");
	}
%>