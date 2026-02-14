<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
	<%@taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>
	<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
	<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
	
	<sql:setDataSource 
		url="jdbc:mysql://localhost:3306/sghe"
		driver="com.mysql.jdbc.Driver"
		user="root" password="tide"
		var="datasourceSGHE"
		/>
	<sql:query 
		var="rsUsers"
		sql="select * from users"
		dataSource="${datasourceSGHE}"
		/>
	
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" href="./css_final.css">
<title>Insert title here</title>
</head>
<body>
    <div class="outer-wrapper">
    <div class="table-wrapper">
    <table>
        <thead>
        <tr>
            <th>Codigo</th>
            <th>Nome</th>
            <th>Apelido</th>
            <th>Genero</th>
            <th>Cargo</th>
            <th>Unidade</th>
            <th>Endereço</th>
            <th>Contacto</th>
            <th>Conta</th>
            <th>Senha</th>
            <th>Data de Emissão</th>
        </tr>
        </thead>
        <tbody>
        	<c:forEach var="listUser" items="${rsUsers.rows}">
            <tr>
                <td>${listUser['usercode']}</td>
                <td>${listUser['username']}</td>
                <td>${listUser['userlastname']}</td>
                <td>${listUser['usergenre']}</td>
                <td>${listUser['userjob']}</td>
                <td>${listUser['userunity']}</td>
                <td>${listUser['useraddress']}</td>
                <td>${listUser['usercontact']}</td>
                <td>${listUser['usertype']}</td>
                <td>${listUser['userpass']}</td>
                <td>${listUser['userrg']}</td>
            </tr>
            </c:forEach>
         </tbody>
     </table>
    </div>
    </div>

</body>
</html>