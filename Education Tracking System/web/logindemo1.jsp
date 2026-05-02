<%@page  import="java.sql.*" %> 

<%
String s1=request.getParameter("u1");
String s2=request.getParameter("u2");
try
{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql:///student?allowPublicKeyRetrieval=true&useSSL=false","root","root");
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from regis where UNAME='"+s1+"' AND UPASS='"+s2+"' ");
if(rs.next())
{
    response.sendRedirect("menudemo.jsp");
}
else
{
response.sendRedirect("logindemo.jsp?s1=invalid username and pass");
}
con.close();
}
catch(Exception e1)
{
out.println(e1);
}
%>