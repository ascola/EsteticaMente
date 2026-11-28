<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="java.util.*,bean.Prodotto,bean.Ordine,bean.Utente,model.UtenteModel"%>
    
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
	<title>Chi siamo</title>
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
  	

 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#ffffff;
    }
    
    .contenitore{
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
 .bordoSxT{
 border-left: 1px dashed white;
 }
 .bordoSxW{
 border-left: 1px solid white;
 }
 
 .bordoDx{
 border-right: 1px solid black;
 }
 .bordoDxT{
 border-right: 1px dashed white;
 }
 .bordoDxW{
 border-right: 1px solid white;
 }
 .scomparsa{
 display:true;
 }
 .colore1{
 background-color: red;
 }
 .colore2{
 background-color: blue;
 }
 .altezza1{
  height:359px;
 }
 .textNero{
 color:black;
 }
  .bottoneAvanza{
  background-color:#118a04;
  border: 1px solid black;
  color:white;
  height:48px;
  width:143px;
  margin:auto;
  
  }
  .bottoneAvanza:hover{
  background-color:#118a04;
  }
  .bottoneAvanza:visited{
  background-color:#118a04;
  }
   .bottoneElimina{
  background-color:#115401;
  border: 1px solid black;
  color:white;
  height:48px;
  width:143px;
  margin:auto;
  }
  .bottoneElimina:hover{
  background-color:#115401;
  }
  .bottoneElimina:visited{
  background-color:#115401;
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
    
  .scomparsa{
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
       			 <li ><a href="http://<%=Localhost%>:8080/EsteticaMente/index.jsp">Home</a></li>
      			 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoProdotti">Catalogo</a></li>
        		 <li><a href="http://<%=Localhost%>:8080/EsteticaMente/Occasioni.jsp">Promozioni</a></li>
        		<%if(usern != null) { %>
        		<li class="active"><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoOrdini">Ordini</a></li>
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
<!-- inizio -->
	<%
		Iterator<?> it = lista.iterator();
		while(it.hasNext()) {
			Ordine ord = (Ordine) it.next();
	%>
	<!-- titolo ordine -->
	<div class="row">
		<!-- spazio -->
		<div class="col-sm-1"></div>
		<!-- numero ordine -->
  		<div class="col-sm-7  contenitore bordoSopra bordoSotto bordoSx">
  			<br>
  			<b>NUMERO ORDINE : <%= ord.getId() %></b>
  			<br><br>
  		</div>
  		<!-- utente ordine -->
  		<div class="col-sm-3  contenitore bordoSopra bordoSotto bordoDx">
  			<br>
  			<b>UTENTE ORDINE : <%= ord.getUtenteOrdine() %></b>
  			<br><br>
  		</div>
  		<!-- spazio -->
		<div class="col-sm-1"></div>
	</div>
	
	<!-- spazio -->
	<div class="row">
		<div class="col-sm-12"><br></div>
	</div>
	<!-- informazione ordine -->
	<div class="row">
		<!-- spazio -->
			<div class="col-sm-1"><br></div>
		<!-- colonna 1 -->
		<div class="col-sm-4 contenitore altezza1  bordoSopra bordoSotto bordoSx">
		<br>
		<!-- spiegazione -->
		 <div class="row">
			<!-- nome prodotto -->
			<div class="col-sm-6 text-center"><b>PRODOTTI</b><br><br></div>
			<!-- quantita prodotto -->
			<div class="col-sm-6  text-center"><b>QUANTITA</b><br><br></div>
		</div>
			<!-- ciclo per visualizzare prodotti -->
			<% ArrayList<Prodotto> listaProdotti = new ArrayList<Prodotto>();
					listaProdotti =ord.getProdotto();%>
			<%for(Prodotto pr : listaProdotti){%>
					 <div class="row">
					 	<!-- nome prodotto -->
						<div class="col-sm-6 bordoDxT text-center"><br><%=pr.getNome()%><br></div>
						<!-- quantita prodotto -->
						<div class="col-sm-6  text-center"><br><%=pr.getQuantita() %><br></div>
					</div>
				<% } %>
		<br>
		</div>
		<!-- colonna spazio -->
		<div class="col-sm-1 scomparsa contenitore altezza1 bordoSopra bordoSotto bordoSxW "></div>
		<!-- colonna 2 -->
		<div class="col-sm-3 contenitore altezza1 bordoSopra bordoSotto   bordoDxW">
		<!-- dati utente -->
		<br>
		<b>DATI UTENTE</b>
		<br><br>
			<%
			Utente usr = new Utente();
			UtenteModel model = new UtenteModel();
			usr = model.returnInfo(ord.getUtenteOrdine());
			%>
			<b>
			username: <%= usr.getUsername() %><br>
			Nome: <%= usr.getNome() %><br>
			Cognome: <%= usr.getCognome() %><br>
			e-Mail: <%= usr.geteMail() %><br>
			codice fiscale: <%= usr.getCodiceFiscale() %><br>
			data nascita: <%= usr.getDataNascita() %><br>
			citta nascita: <%= usr.getCittaNascita() %><br>
			citta residenza: <%= usr.getCittaResidenza() %><br>
			via: <%= usr.getVia() %> <br>
			numero civico: <%= usr.getNumeroCivico() %> <br>
			cap: <%= usr.getCap() %> <br>
			</b>
		<br>
		</div>
		
		<!-- colonna 3 -->
		<div class="col-sm-2 contenitore altezza1 bordoSopra bordoSotto bordoDx">
		<br>
		<!-- riga totale -->
			<div class="row">
					<div class="col-sm-12">
					<br>
					<b>PREZZO TOTALE : <%=ord.getPrezzoTotale() %></b>
					<br>
					</div>
			</div>
		<!-- riga stato -->
			<div class="row">
					<div class="col-sm-12">
					<br><b>STATO ORDINE : <%=ord.getStato() %></b>
					<br>
					</div>
			</div>
		<!-- spazio -->
			<div class="row">
					<div class="col-sm-12">
					<br><br><br>
					</div>
			</div>
		<!-- avanza stato -->
			<div class="row text-center">
					<div class="col-sm-12 textNero">
					
					<form action="AvanzaStato" name="modifica" method="post" >
  						<select name="stato" >
   							<option value="Da spedire" selected="selected">Da spedire  </option>
  					 		<option value="Spedito"> Spedito  </option>
   							<option value="Arrivato"> Arrivato  </option>
  						</select>
							<input type="hidden" name="idOrdine" value=<%= ord.getId()%>><br><br>
							<button class="btn btn-lg btn-primary btn-block bottoneAvanza" type="submit"><b><h6>AVANZA STATO</h6></b></button>
							
							
					</form>
					</div>
			</div>
		<!-- elimina ordine -->
			<div class="row">
					<div class="col-sm-12 textNero">
					<br>
					<form action="EliminaOrdine" name="elimina" method="post" >
						<input type="hidden" name="idOrd" value=<%= ord.getId() %>>
						<button class="btn btn-lg btn-primary btn-block bottoneElimina" type="submit"><b><h6>ELIMINA ORDINE</h6></b></button>
					</form>
					<br>
					</div>
			</div>
		<br><br>
		</div>
		<!-- spazio -->
		<div class="col-sm-1">
			<br>
		</div>
	</div>
	<!-- spazio -->
	<div class="row">
		<div class="col-sm-12"><br><br></div>
	</div>
	<%}%>
<!-- fine -->
<br><br><br><br><br><br><br><br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>