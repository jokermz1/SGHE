<%@page import="dao.UseryDao"%>
<jsp:useBean id="user" class="model.User"></jsp:useBean>
<jsp:setProperty property="*" name="user"/>
<%
int i=UseryDao.updateUser(user);
response.sendRedirect("./ListarUser.jsp");
%>