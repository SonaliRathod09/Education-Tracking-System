function PassValid()
{
    a=document.getElementById('t1').value;
    if(a.length<4)
    {
        document.getElementById('x').innerHTML="WEAK";
         document.getElementById('x').style.background="black";
         document.getElementById('x').style.color="red";
    }
    else if(a.length<8)
    {
        document.getElementById('x').innerHTML="GOOD";
        document.getElementById('x').style.background="black";
         document.getElementById('x').style.color="yellow";
    }
    else
    {
        document.getElementById('x').innerHTML="STRONG";
        document.getElementById('x').style.background="black";
         document.getElementById('x').style.color="green";
    }
}