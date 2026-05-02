<%@page  import="java.sql.*" %> 
<%
String s1=request.getParameter("u1");
String s2=request.getParameter("u2");
String s3=request.getParameter("u3");


try
{
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql:///student?allowPublicKeyRetrieval=true&useSSL=false","root","root");
Statement st=con.createStatement();
st.executeUpdate("insert into regis values('"+s1+"','"+s2+"','"+s3+"')");
con.close();
response.sendRedirect("logindemo.jsp");
}
catch(Exception e1)
{
out.println(e1);
}
%>