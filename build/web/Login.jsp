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
      <li class="first"><a href="index.html"><em>H</em>OME</a></li>
      <li><a href="Register.jsp"><em>R</em>egister</a></li>
      <li><a href="Login.jsp"><em>L</em>ogin</a></li>
      <li><a href="Admin.jsp"><em>A</em>dmin</a></li>
       </ul>
  </div>
  <div id="body">
   
    
      <center>   
      <div style="width:500px;height:500px;border:1px solid white;">
          <h2 style="margin-top: 20px;">USER LOGIN</h2>
       <form action="LoginAction.jsp" method="post">
           <%
           String msg=request.getParameter("msg");
           if(msg!=null){
            %>
            <font color="green" size="5"><%=msg%></font>
            <%
           }
           %>
         
              <table>
                  <tr><th>USERNAME</th><td><input type="text" name="uname" required=""/></td></tr>
                  <tr></tr><tr></tr><tr></tr><tr></tr><tr></tr><tr></tr><tr></tr>
                  <tr><th>PASSWORD</th><td><input type="password" name="pwd" required=""/></td></tr>
                  <tr></tr><tr></tr><tr></tr><tr></tr><tr></tr><tr></tr><tr></tr><tr></tr>
                  <tr><th></th><td><input type="submit" value="Login"/>&nbsp;<input type="reset" value="Reset"/></td></tr>
                  <tr><th></th><td>Don't Have an Account ?    <a href="Register.jsp">REGISTER</a></td></tr>
              </table>
          </form>
        </form>   
      </div>
      </center>
       
     
      </div>
  
    
</body>
</html>
