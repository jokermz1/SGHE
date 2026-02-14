<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="dao.UseryDao"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title></title>
</head>
<body>  
<jsp:useBean id="p" class="model.Patient"></jsp:useBean>  
<jsp:setProperty property="*" name="p"/>  
<%  
int i=UseryDao.send(p);
if(i>0){  
response.sendRedirect("/SGHE/MaternidadeDash/maternidade.html");  
}else{  
response.sendRedirect("/SGHE/MaternidadeDash/atestados/ATT1/index.html");  
} 
%>  
</body>
</html>