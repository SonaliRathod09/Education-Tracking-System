<%@page import="java.sql.*" %>


<html>
    <head>
        <link rel="stylesheet" href="style.css"/>
    </head>
    <body>
        <%@include file="menudemo2.jsp"%>
        <div id="mydata">
<center>
    <form action="searchdemo.jsp">
<table cellpadding="12px">

<tr>
<td>Roll No.</td>
<td><input type="text" name="u1" class="t1" placeholder="Enter Roll No."></td>
</tr>

<tr>
    <th colspan="2"><input type="submit" name="b1" class="b1" value="search"></th>
</tr>
</table>
    

    <%
String s1=request.getParameter("b1");
if(s1!=null)
{
    String s11=request.getParameter("u1");
    try
    {
       Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql:///student?useSSL=false","root","root");
Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from insdemo where URNO='"+s11+"' ");
if(rs.next())
{
    %>
    
    <!--<form action="searchdemo.jsp"> -->
        
        <table cellpadding="12px">

<tr>
<td>Roll No.</td>
<td><input type="text" value=<%=rs.getString(1) %> name="n1" class="t1" placeholder="Enter Roll No."></td>
</tr>

<tr>
    <td>Name</td>
<td><input type="text" value=<%=rs.getString(2) %> name="n2" class="t1" placeholder="Enter Name"></td>
</tr>

<tr>
<td>Physics</td>
<td><input type="text" value=<%=rs.getString(3) %> name="n3" class="t1" placeholder="Enter physics marks"></td>
</tr>

<tr>
<td>Chemistry</td>
<td><input type="text" value=<%=rs.getString(4) %> name="n4" class="t1" placeholder="Enter chemistry marks"></td>
</tr>

<tr>
<td>MATHS</td>
<td><input type="text" value=<%=rs.getString(5) %> name="n5" class="t1" placeholder="Enter Maths marks"></td>
</tr>


<tr>
    <th colspan="2"><input type="submit" name="b2" class="b1" value="update"></th>
</tr>
        </table>
    </form>
    <%
}
else
{
    %>
    <%= "invalid Roll No..." %>
    
    <%
}
con.close();
}
catch(Exception e)
{
%>
    <%= e %>
    
    <%
}
%>

<%
}
%>
</center>
        </div>
    </body>
</html>