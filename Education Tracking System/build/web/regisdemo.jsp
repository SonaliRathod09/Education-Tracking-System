<html>
    <head>
        <link rel="stylesheet" href="style.css" />
        <script type="text/javascript">
         function valid()
{
    form=document.getElementById('f');
    t1=document.getElementById('t1').value;
    t2=document.getElementById('t2').value;
    t3=document.getElementById('t3').value;
    if(t1.length>=4 && t2.length>=4 && t3.length>=10 )

    {
          form.submit();
        }
    else
    {
       alert("Please Enter atleast 5 character");
    }
        }
        </script>
    </head>
    <body>
        <%@include file="menudemo1.jsp" %>
        <div id="mydata">
                        <center>

                            <form action="regisdemo1.jsp" id="f">
            
        
                                <table cellpadding="12px" style="border-radius: 10px;">
                <caption style="color: black; font-size: 15px; font-weight: bold;">Registration Page</caption>
                <tr>
                    <td>Enter Name</td>
                    <td><input type="text" class="t1" name="u1" id="t1"  placeholder="Enter Name..."></td>
                </tr>
                <tr>
                    <td>Enter Password</td>
                    <td><input type="password" class="t1" name="u2" id="t2" placeholder="Enter pass..."></td>
                </tr>
                <tr>
                    <td>Enter Contact No.</td>
                    <td><input type="text"  name="u3" class="t1" id="t3" placeholder="Enter contact NO.."></td>
                </tr>
               
                <tr>
                    <th colspan="2"><input type="button" onclick="valid()" class="b1" value="Register"></th>
                </tr>
                
            </table>
        </form>
                    </center>

                </div>
            
    </body>
</html>