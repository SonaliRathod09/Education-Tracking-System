<%@page  import="java.sql.*" %> 


<%
try
{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql:///student?useSSL=false","root","root");
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from insdemo");
%>

<html>
<head>
<link rel='stylesheet' href='style.css'/>
</head>
<body>
    
    <%@include file= "menudemo2.jsp" %>
    
<div id='mydata'>
<center>
<table cellpadding='12' style='border-radius: 10px;'> 
    
<tr>
<th>Roll No.</th>
<th>Name</th>
<th>Physics</th>
<th>Chemistry</th>
<th>Maths</th>
</tr>

<%
while(rs.next())
{
    %>
    
<tr>
    <td><%= rs.getString(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4 )%></td>
    <td><%= rs.getString(5) %></td>

</tr>

<%
}
%>

</table>
</center>

<%
con.close();
}
catch(Exception e)
{
out.println(e);
}
%>

</div>
</body>
</html>