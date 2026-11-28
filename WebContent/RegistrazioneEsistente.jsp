<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%
	String usern = (String) request.getSession().getAttribute("username");
	String ruolo = (String) request.getSession().getAttribute("ruolo");
	//localhost 127.0.0.1
		String Localhost = "127.0.0.1";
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
  	
	.carousel {
   	 position: relative;
   	 width: 80%;
   	 margin:auto;
   	 margin-top: 30px;
	}
    .carousel-inner img {
      width: 100%; /* Set width to 100% */
      margin: auto;
      min-height:200px;
      max-height:400px
 	 }
  
  	.lista1{
 	display: true;
 	 }
 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#ffffff;
    }
    .reg{
     background-color:#ffffffe6;
	 min-height:866px;
	 margin:auto;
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
.bottone{
width: 114px;
margin :auto;
}
  /* Hide the carousel text when the screen is less than 600 pixels wide */
  @media (max-width: 800px) {
      .lista1{
  display: none;
  }
  }
  @media (max-width: 600px) {
  	.carousel {
   	 width: 100%;
   	 margin:auto;
   	 margin-top:-50px;
   
	}
    .carousel-caption {
      display: none; 
    }
    
     .lista1{
  display: none;
  }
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
     			    <a  class="navbar-brand" href ="http://<%=Localhost%>:8080/EsteticaMente/ChiSiamo.jsp">Chi siamo</a>
    		</div>
    		<div class="collapse navbar-collapse" id="myNavbar">
     		 <ul class="nav navbar-nav">
       			 <li ><a href="http://<%=Localhost%>:8080/EsteticaMente/index.jsp">Home</a></li>
      			 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoProdotti">Catalogo</a></li>
        		 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/Occasioni.jsp">Promozioni</a></li>
        		<%if(usern != null) { %>
        		<li><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoOrdini">Ordini</a></li>
        		<%} %>
      		</ul>
      		<ul class="nav navbar-nav navbar-right">
      		<%if(usern != null) { %>
      			<%if("amministratore".equals(ruolo)) { %>
      			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Anagrafica"><span class="glyphicon glyphicon-user"></span> <%= usern%></a></li>
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Logout"><span class="glyphicon glyphicon-log-out"></span> Logout</a></li>
      			<%}%>
      			<% if("utente".equals(ruolo)) {%>
      			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Anagrafica"><span class="glyphicon glyphicon-user"></span> <%= usern%></a></li>
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Logout"><span class="glyphicon glyphicon-log-out"></span> Logout</a></li>
      			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/visualizzaCarrello"><span class="glyphicon glyphicon-shopping-cart"></span> carrello</a></li>
      			<%} %>
       		<%}else{ %>
       			<li class="active"><a href="http://<%=Localhost%>:8080/EsteticaMente/Registrazione.jsp"><span class="glyphicon glyphicon-user"></span> Registrati</a></li>
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Login.jsp"><span class="glyphicon glyphicon-log-in"></span> Login</a></li>
        		<li ><a href="http://<%=Localhost%>:8080/EsteticaMente/LoginNotifica.jsp"><span class="glyphicon glyphicon-shopping-cart"></span> carrello</a></li>
        		<%} %>
      		</ul>
   			</div> 
 	   </div>
	</nav>
	
	
<br>


<div class="container-fluid bg-3  "> 
<div class="row">
  <div class="col-sm-12"><br></div>
     </div>
  
<div class="row">
  <div class="col-sm-3"></div>
    <div class="col-sm-6 "><div class="alert alert-warning">
  <strong>Sorry! </strong> l'username è già esistente prova con un altro username ...</div>
  <br><br>
</div>

     <div class="col-sm-3"></div>
     </div>
  <div class="row">
  <div class="col-sm-3"></div>
  <div class="col-sm-1 reg lista1"></div>
    <div class="col-sm-4 reg">
      <form action="Registration" name="reg" method="post" >
				<fieldset>
				
					<legend><br>Dati anagrafici</legend>
					Nome: <input type="text" name="nome" placeholder="nome..." /><br><br>
					Cognome: <input type="text" name="cognome" placeholder="cognome..." /><br><br>
					e-Mail: <input type="text" name="eMail" placeholder="e-mail..." /><br><br>
					Codice Fiscale: <input type="text" name="codiceFiscale" placeholder="codice fiscale..." /><br><br>
					Data di nascita: <input type="text" name="dataNascita" placeholder="gg/mm/aaaa"/><br><br>
					CittaNascita: <input type="text" name="cittaNascita" placeholder="citta di nascita..." /><br><br>
					CittaResidenza: <input type="text" name="cittaResidenza" placeholder="citta di residenza..." /><br><br>
					Via: <input type="text" name="via" placeholder="via..." /><br><br>
					numero Civico: <input type="number" placeholder="civico..." name="numeroCivico" /><br><br>
					CAP: <input type="number" placeholder="CAP..." name="cap" /><br><br>
					
				</fieldset>
				<fieldset>
				
					<legend><br>Dati utente</legend>
					Username: <input type="text" name="username" value="" placeholder="username..." /><br><br>
					Password: <input type="password" name="password1" value="" placeholder="password..." /><br><br>
					Reinserisci password: <input type="password" value ="" name="password2" placeholder="password..." /><br><br>
				</fieldset><br>
				<button class="btn btn-lg btn-primary btn-block bottone" width ="50px" type="submit"> registrati</button><br><br>
			</form>
      
    </div>
    <div class="col-sm-1 reg lista1">
    <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
    </div>
    <div class="col-sm-3"></div>
  </div>
</div><br>
<br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>