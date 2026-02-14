<%@page import="dao.UseryDao"%>
<jsp:useBean id="user" class="model.User"></jsp:useBean>
<jsp:setProperty property="*" name="user"/>
<%
UseryDao.deleteUser(user);
response.sendRedirect("./tables.jsp");
%>