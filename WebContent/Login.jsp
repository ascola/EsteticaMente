
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%
 String usern = (String) request.getSession().getAttribute("username");
	String ruolo = (String) request.getSession().getAttribute("ruolo");
	//localhost 127.0.0.1
		String Localhost = "127.0.0.1";
	
	if(usern != null ) {
		response.sendRedirect("index.jsp");
		return;
	}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="it">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>EsteticaMente</title>
	<link rel="icon" href="./Immagini/logo.jpg">
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
  	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js"></script>
  	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
  	<script type="text/javascript">
  	function ModuloLogin() {
  		var username = document.log.username.value;
  		var password = document.log.password.value;
  		
  		if((username == "") || (username == "undefined")) {
  			alert("Campo obbligatorio! Inserire l'username!");
  			document.log.username.focus();
  			return false;
  		} else if((password == "") || (password == "undefined")) {
  			alert("Campo obbligatorio! Inserire la password!");
  			document.log.password.focus();
  			return false;
  		} else {
  			return true;
  		}
  	}
  	</script>
 		<style type="text/css">
 	body{
 	background: gray;
 	}
	.jumbotron {
      margin-bottom: 0;
      background-color: white;
      max-height:160px;
    }
    .img-responsive{
    margin:auto;
    margin-top:-19px;
   max-height: 240px;
    max-width:480px;
    }
    .navbar {
      margin-bottom: 50px;
      border-radius: 0;
      max-height:400px;
      background-color: #c34f66;
      border-color:#0E3605;
    }
  	.form-signin
{
    max-width: 330px;
    padding: 15px;
    margin: 0 auto;
}
.form-signin .form-signin-heading, .form-signin .checkbox
{
    margin-bottom: 10px;
}
.form-signin .checkbox
{
    font-weight: normal;
}
.form-signin .form-control
{
    position: relative;
    font-size: 16px;
    height: auto;
    padding: 10px;
    -webkit-box-sizing: border-box;
    -moz-box-sizing: border-box;
    box-sizing: border-box;
}
.form-signin .form-control:focus
{
    z-index: 2;
}
.form-signin input[type="text"]
{
    margin-bottom: -1px;
    border-bottom-left-radius: 0;
    border-bottom-right-radius: 0;
}
.form-signin input[type="password"]
{
    margin-bottom: 10px;
    border-top-left-radius: 0;
    border-top-right-radius: 0;
}
.account-wall
{
    margin-top: 20px;
    padding: 40px 0px 20px 0px;
    background-color: #f7f7f7;
    -moz-box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.3);
    -webkit-box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.3);
    box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.3);
}
.login-title
{
    color: #555;
    font-size: 18px;
    font-weight: 400;
    display: block;
}
.profile-img
{
    width: 96px;
    height: 96px;
    margin: 0 auto 10px;
    display: block;
    -moz-border-radius: 50%;
    -webkit-border-radius: 50%;
    border-radius: 50%;
}
.need-help
{
    margin-top: 10px;
}
.centarto{margin:auto;}
.new-account
{
    display: block;
    margin-top: 10px;
}
 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#ffffff;
      
    }
   .lunghezza{
   height:200px;
   }
    .registrazione{
    color:white;
    align:center;
    }
    .registrazione:hover{
    text-decoration: none;
    color:#0f65b0;
    }
  /* Hide the carousel text when the screen is less than 600 pixels wide */
  @media (max-width: 600px) {
    }
   
 		</style>
</head>

<body>
	<div class="jumbotron">
  		<div class="container text-center">
    		<img src="Immagini/banner_top.png" class="img-responsive" style="width:100%"  alt="logo">
  		</div>
	</div>
	<nav class="navbar navbar-inverse">
  		<div class="container-fluid">
   			 <div class="navbar-header">
     			 <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
       				 <span class="icon-bar"></span>
       				 <span class="icon-bar"></span>
       				 <span class="icon-bar"></span>                        
     			 </button>
     			   <a  class="navbar-brand" href ="http://<%=Localhost%>:8080/EsteticaMente/ChiSiamo.jsp">Chi Siamo</a>
    		</div>
    		<div class="collapse navbar-collapse" id="myNavbar">
     		 <ul class="nav navbar-nav">
       			 <li ><a href="http://<%=Localhost%>:8080/EsteticaMente/index.jsp">Home</a></li>
      			 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoProdotti">Catalogo</a></li>
        		 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/Occasioni.jsp">Promozioni</a></li>
      		</ul>
      		<ul class="nav navbar-nav navbar-right">
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Registrazione.jsp"><span class="glyphicon glyphicon-user"></span> Registrati</a></li>
       			<li class="active"><a  href="http://<%=Localhost%>:8080/EsteticaMente/Login.jsp"><span class="glyphicon glyphicon-log-in"></span> Login</a></li>
        		<li ><a href="http://<%=Localhost%>:8080/EsteticaMente/LoginNotifica.jsp"><span class="glyphicon glyphicon-shopping-cart"></span> carrello</a></li>
      		</ul>
   			</div>
 	   </div>
	</nav>
	
	<div class="container centrato">
    <div class="row">
        <div class="col-sm-6 col-md-4 col-md-offset-4 centrato">
            <div class="account-wall">
                <img class="profile-img" src="./Immagini/img_avatar1.png" alt="">
                <form class="form-signin centrato" action="Login" onSubmit="return  ModuloLogin()" name="log" method="post">
                <input type="text" class="form-control" placeholder="username" name="username" >
                <input type="password" class="form-control" placeholder="Password" name="password" >
                <button class="btn btn-lg btn-primary btn-block" type="submit">
                    Sign in</button>
                </form>
            </div>
            <a class ="registrazione" href="http://<%=Localhost%>:8080/EsteticaMente/Registrazione.jsp" class="text-center new-account"><p align="center"><b>non sei ancora registrato</b></p></a>
        </div>
    </div>
</div>
<br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>