<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.util.*,bean.Prodotto"%>
    
<%
int i=0;

	ArrayList<?> lista = (ArrayList<?>) request.getSession().getAttribute("Elenco");
%>
<%
	String usern = (String) request.getSession().getAttribute("username");
	String ruolo = (String) request.getSession().getAttribute("ruolo");
	String link = null;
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
 	 .immagineProdotto{
 max-height:165px;

 }
 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#ffffff;
    }
    
  /* Hide the carousel text when the screen is less than 600 pixels wide */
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
     			   <a  class="navbar-brand" href ="http://<%=Localhost%>:8080/EsteticaMente/ChiSiamo.jsp">Chi Siamo</a>
    		</div>
    		<div class="collapse navbar-collapse" id="myNavbar">
     		 <ul class="nav navbar-nav">
     	
       			 <li class="active"><a href="http://<%=Localhost%>:8080/EsteticaMente/index.jsp">Home</a></li>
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
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Registrazione.jsp"><span class="glyphicon glyphicon-user"></span> Registrati</a></li>
       			<li><a href="http://<%=Localhost%>:8080/EsteticaMente/Login.jsp"><span class="glyphicon glyphicon-log-in"></span> Login</a></li>
        		<li ><a href="http://<%=Localhost%>:8080/EsteticaMente/LoginNotifica.jsp"><span class="glyphicon glyphicon-shopping-cart"></span> carrello</a></li>
        		<%} %>
      		</ul>
   			</div>
 	   </div>
	</nav>
	
	<div id="myCarousel" class="carousel slide" data-ride="carousel">
    <!-- Indicators -->
    <ol class="carousel-indicators">
      <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
      <li data-target="#myCarousel" data-slide-to="1"></li>
      <li data-target="#myCarousel" data-slide-to="2"></li>
    </ol>

    <!-- Wrapper for slides -->
    <div class="carousel-inner" role="listbox">
      <div class="item active">
        <img src="Immagini/slide_4.jpg" alt="Image">
        <div class="carousel-caption">
          <h3>noi mettiamo il cuore in quello che facciamo</h3>
        
        </div>      
      </div>

      <div class="item">
        <img src="Immagini/slide_5.jpg" alt="Image">
        <div class="carousel-caption">
          <h3>Consulta il nostro catalogo</h3>
        </div>      
      </div>
      <div class="item">
        <img src="Immagini/slide_6.jpg" alt="Image">
        <div class="carousel-caption">
          <h3>Consulta il nostro catalogo </h3>
        </div>      
      </div>
    </div>
   			 <!-- Left and right controls -->
    		<a class="left carousel-control" href="#myCarousel" role="button" data-slide="prev">
     			 <span class="glyphicon glyphicon-chevron-left" aria-hidden="true"></span>
     			 <span class="sr-only">Previous</span>
    		</a>
    		<a class="right carousel-control" href="#myCarousel" role="button" data-slide="next">
     		 	<span class="glyphicon glyphicon-chevron-right" aria-hidden="true"></span>
      			<span class="sr-only">Next</span>
    		</a>
	</div>
	
<br><br><br><br><br>
<div class="container-fluid bg-3 text-center ">    
  <div class="row">
    <div class="col-sm-3">
      <p><b>Cipria</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=cipria"> 
     	<img src="Immagini/cipria.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
      <p><b>Rossetto</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=lipgloss"> 
     	<img src="Immagini/lipglosslancome.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
      <p><b>Blush</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=blush"> 
     	<img src="Immagini/blush.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3">
     <p><b>Fondotinta</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=fondotinta"> 
     	<img src="Immagini/fondotinta.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
  </div>
</div><br>
<div class="container-fluid bg-3 text-center lista1">    
  <div class="row">
    <div class="col-sm-3">
       <p><b>Matita occhi</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=matita"> 
     	<img src="Immagini/matita.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
      <p><b>Eyeliner</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=eyeliner"> 
     	<img src="Immagini/eyeliner.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
     <p><b>Mascara</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=mascara"> 
     	<img src="Immagini/mascara.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3">
      <p><b>Ombretti</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=ombretti"> 
     	<img src="Immagini/ombretti.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
  </div>
</div><br>
<div class="container-fluid bg-3 text-center lista1">    
  <div class="row">
    <div class="col-sm-3">
       <p><b>Illuminante</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=illuminante"> 
     	<img src="Immagini/illuminante.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
       <p><b>Cipria Hd</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=cipriahd"> 
     	<img src="Immagini/cipriahd.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3"> 
       <p><b>Pennello</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=pennello"> 
     	<img src="Immagini/pennello.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
    <div class="col-sm-3">
       <p><b>Smalto</b></p><br>
     	<a href="http://<%=Localhost%>:8080/EsteticaMente/ricercaProdotti?ordinamento=1&nome=smalto"> 
     	<img src="Immagini/smalto.jpg" class="img-responsive immagineProdotto" width="50" height="50"  style="width:100%"  alt="Image">
  		</a>
    </div>
  </div>
</div>
<br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>