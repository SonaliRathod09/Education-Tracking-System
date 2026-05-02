<%@page import="java.sql.*" %>

<%
    String s1=request.getParameter("u1");
    try
    {
             Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql:///student?useSSL=false","root","root");
Statement st=con.createStatement();
int x= st.executeUpdate("delete from insdemo where UNAME='"+s1+"' ");
if(x!=0)
{
response.sendRedirect("ShowAll.jsp");
}
else
{
out.println("Invalid Roll No...");
}
con.close();
}
    catch(Exception e)
    {
out.println(e);
}
    %>