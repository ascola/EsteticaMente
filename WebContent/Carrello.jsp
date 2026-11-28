<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.util.*,bean.Prodotto,bean.Carrello"%>
    
<%
int i=0;

	Carrello cart = (Carrello) request.getSession().getAttribute("Carrello");
	ArrayList<Prodotto> lista = (ArrayList<Prodotto>)cart.getProdotto();
	Double prezzoTotale =0.0;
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
  	
.contenitore{
  background-color: #363131;
  border: 1px solid black;
  color:white;
 }
 .contenitoreProdotti{
  background-color: #363131;
  color:white;
 }
 .bordoSopra{
 border-top: 1px solid black;
 }
 .bordoSotto{
 border-bottom: 1px solid black;
 }
 .bordoSx{
 border-left: 1px solid black;
 }
 .bordoDx{
 border-right: 1px solid black;
 }
 .prezzototale{
  background-color: #2F800B;
  border: 1px solid black;
  color:white;
 }
 .contenitore3{
  background-color: red;
  color:white;
 }
 .contenitore4{
  background-color: green;
  color:white;
 }
 .contenitore5{
  background-color: orange;
  color:white;
 }
 .contenitore6{
  background-color: red;
  color:white;
 }
 .acquista{
  
 }
  .bottoneAcquista{
  background-color:#e9b607;
  border: 1px solid black;
  color:white;
  height:61px;
  min-width:149px;
  }
  .bottoneAcquista:hover{
  background-color:#e9b707;
  }
  
  
   .bottoneElimina{
 background-color: #e93707;
border: 1px solid black;
color: white;
height: 30px;
width: 30px;
padding-top: 2px;
padding-left: 8px;
margin-left: 140px;
  }
  .bottoneElimina:hover{
  background-color:#e93707;
  }
  .bottoneElimina:visited{
  background-color:#e93707;
  }
   .bottoneModifica{
  background-color:#118a04;
  border: 1px solid black;
  color:white;
  height:45px;
  width:121px;
  margin:auto;
  }
  .bottoneModifica:hover{
  background-color:#118a04;
  }
  .bottoneModifica:visited{
  background-color:#118a04;
  }
  .descrizione{
  height:239px;
  
  }
  .colonna{
  height:202px;
  }
  .modifica{
  color: black;
  }
  .modificacampo{
  wight:50px;
  }
  .contenitoreProdotti{
  min-height: 300px;}
  .immagineProdotto{margin-top: 32px;}
 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#ffffff;
    }
    .lunghezzaModificaNum{
    width:121px;
    }
  /* Hide the carousel text when the screen is less than 600 pixels wide */
  @media (max-width: 800px) {
  	.carousel {
   	 width: 100%;
   	 margin:auto;
   	 margin-top:-50px;
   
	}
    .carousel-caption {
      display: none; 
    }
    
    
 .contenitore2{
display: none;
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
      			<li class="active"><a href="http://<%=Localhost%>:8080/EsteticaMente/visualizzaCarrello"><span class="glyphicon glyphicon-shopping-cart"></span> carrello</a></li>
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
<br>	
<!-- barra informmazione -->
  <div class="row ">
  <div class="col-sm-1 contenitore2"> </div>
  <div class="col-sm-5 contenitore2 contenitore text-center"><br><b>PRODOTTO</b><br><br></div>
  <div class="col-sm-1 contenitore2 contenitore text-center"><br><b>PREZZO</b><br><br></div>
  <div class="col-sm-2 contenitore2 contenitore text-center"><br><b>QUANTITA'</b><br><br></div>
  <div class="col-sm-1 contenitore2"> </div>
  <div class="col-sm-1 acquista text-center"> 
  	<form action="AcquistaCarrello" name="creaOrdine" method="post" >
				<input type="hidden" name="idCarrello" value=<%=cart.getIdCarrello() %>>
					<%
				Iterator<?> itr = lista.iterator();
				while(itr.hasNext()) {
					Prodotto prd = (Prodotto) itr.next();
					 prezzoTotale +=  (prd.getPrezzo() * prd.getQuantita());
				}
				%>
					<input type="hidden" name="prezzo" value=<%=  prezzoTotale %>>
					<button class="btn btn-lg btn-primary btn-block bottoneAcquista" type="submit"><b>ACQUISTA</b></button>
					</form>
  </div>
  <div class="col-sm-1 "> </div>
</div>
<br><br>
<%
    prezzoTotale=0.0;
	Iterator<?> it = lista.iterator();
	while(it.hasNext()) {
	Prodotto pr = (Prodotto) it.next();
	prezzoTotale +=  (pr.getPrezzo() * pr.getQuantita());
%>
<!-- inizio sequenza -->
<div class="container-fluid bg-3  "> 
	<div class="row ">
	<!-- div spazio  sx -->
		<div class="col-sm-1"><br>
  		</div>
  	<!-- div colonna 1 -->
  		<div class="col-sm-2 text-center  contenitoreProdotti bordoSopra bordoSotto bordoSx "><br>
  			<img class="immagineProdotto" src=<%= pr.getUrlImmagine() %> alt= <%= pr.getNome() %> class="img-rounded"  width="150" height="160">
  			<br><br>
  		</div>
  	<!-- div colonna 2 -->
  		<div class="col-sm-3 contenitoreProdotti bordoSopra bordoSotto ">
  			<br><b><%= pr.getNome() %></b><br><br>
  			<div class="row ">
  				<!-- 1 -->
  				<div class="col-sm-12   Descrizione ">
  				<%= pr.getDescrizione() %>
  				</div>
  				
  				
  			</div>
  		</div>
  	<!-- div colonna 3 -->
  		<div class="col-sm-1 contenitoreProdotti bordoSopra bordoSotto colonna text-center">
  		<br><br><br><br>
  			<%= pr.getPrezzo() %>
  		</div>
  	<!-- div colonna 4 -->
  		<div class="col-sm-2 contenitoreProdotti bordoSopra bordoSotto bordoDx colonna text-center">
  		<div class="col-sm-2 text-center"><br>
  				<form action="EliminaProdottoCarrello" name="elimina" method="post" >
					<input type="hidden" name="idProdotto" value=<%= pr.getIdProdotto() %>>
					<input type="hidden" name="numerocarrello" value=<%= cart.getIdCarrello() %>>
					
					<button class="btn btn-lg btn-primary btn-block bottoneElimina" type="submit"><b>X</b></button>
					
				</form>
			
  		</div>
  		<br><br><br><br><br><br>
  			<form action="ModificaQuantitaCarrello" class="modifica text-center" name="modifica" method="post" >
  					<input class="lunghezzaModificaNum text-center" type ="number"  value=<%=pr.getQuantita()%> name ="quantita">
					<input type="hidden" name="idProdotto" value=<%= pr.getIdProdotto() %>>
					
					<input  type="hidden" name="numerocarrello" value=<%= cart.getIdCarrello() %>>
					<br><br>
					<button class="btn btn-lg btn-primary btn-block bottoneModifica" type="submit"><b>MODIFICA</b></button>
					</form>
  		</div>
  	<!-- div spazio dx -->
  	
  	
  	</div>
</div>
<!-- contenitore vuoto -->
<div class="row ">
	<div class="col-sm-1"><br><br>
  	</div>
 </div>
<%} %>

<%prezzoTotale= Math.round(prezzoTotale * 100.0) / 100.0; %>
<!-- contenitore totale -->
<div class="row ">
	<div class="col-sm-1 "><br><br></div>
	<div class="col-sm-6 contenitore"><br><b>TOTALE</b><br><br></div>
	<div class="col-sm-2 text-center prezzototale"><br><%=prezzoTotale %><br><br></div>
	<div class="col-sm-2"><br><br></div>
 </div>
<br><br><br><br><br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>