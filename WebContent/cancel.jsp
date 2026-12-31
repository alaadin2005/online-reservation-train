<%@ page import ="java.sql.*" %>
<%
String name = (String) session.getAttribute("name");
String c1 = (String) session.getAttribute("c1");
String tno = (String) session.getAttribute("tno");



   Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://"+System.getenv("DB_HOST")+":3306/train_reservation?useSSL=false",
            System.getenv("DB_USER"), System.getenv("DB_PASSWORD"));
    Statement st = con.createStatement();
    //ResultSet rs;
  int i =  st.executeUpdate("delete from bookinfo where name = '"+name+"' and class = '"+c1+"'");
  int j = 0;
  if(i > 0)
   {
   j = st.executeUpdate("update traininfo set no_of_seat_available = no_of_seat_available + 1 where train_no = '" + tno + "' and class = '" +  c1 + "'"); 
 
   }
    
  
   
   

   if (j > 0) {
       //session.setAttribute("userid", user);
       response.sendRedirect("cancelled.jsp");
       //out.print("Ticket Booked Successfull!"+"<a href='success.jsp'>Go to Home to book another ticket</a>");
       //out.print("<br>"+"<br>");
       //out.print("<a href='logout.jsp'>Log out</a>");
   } else { 
       response.sendRedirect("history.jsp");
   }
  
 
%>