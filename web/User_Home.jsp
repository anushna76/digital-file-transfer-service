<%-- 
    Document   : Register
    Created on : Apr 5, 2019, 10:16:37 AM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head>
<title>Model Portfolio template</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<link rel="stylesheet" href="style.css" type="text/css" charset="utf-8" />
</head>
<body>
<div id="wrapper">
  <div id="header">
    <h1>ONLINE SECURE FILE TRANSFER</h1>
  </div>
  <div id="nav">
    <ul>
      <li class="first"><a href="User_Home.jsp"><em>H</em>OME</a></li>
              <li><a href="ViewFiles1.jsp"><em>V</em>iew Files</a></li>
       <li><a href="Login.jsp"><em>L</em>ogout</a></li>
       </ul>
  </div>
  <div id="body">
   
    <%String email=(String)session.getAttribute("email");
    String id=(String)session.getAttribute("id");%>
      <center>  
          
      <div style="width:600px;height:400px;border:1px solid white;">
       <h3 style="float:left;margin:100px;">WELCOME  TO <%=email%></h3>  
      </div>
      </center>
       
     
      </div>
  
    
</body>
</html>
