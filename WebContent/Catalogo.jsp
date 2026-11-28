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
.new-account
{
    display: block;
    margin-top: 10px;
}
 /* Add a gray background color and some padding to the footer */
    footer {
      background-color: #c34f66;
      padding: 25px;
      color:#c34f66;
      clear:both;
    }
 .ricerca{
 background-color: blanchedalmond;
 }
 .contenitore{
 background-color: #363131;
 }
 .immagineProdotto{
 
 }
 .titoloProdotto{
 margin-top: -26px;
 margin-right:10px;

 color:white;
 }
 .descrizioneProdotto{

 color:white;
 }
 .prezzoProdotto{
 
 color:white;
 }
 .quantitaProdotto{
 
 color:white;
 }

 a:link {
    color: white;
}
a:visited {
    color: white;
}
a:hover {
    color: green;
}
a:active {
    color: white;
}
.lunghezzain{
width:40px;
}

.ricercaSelect{
height:26px;
}
.ricercaInput{
width:183px;
}
.selectNumero{
width: 165px;
margin-left: -29px;
}

.bottoneElimina{
width: 206px;
background-color: #115401;
margin: auto;
height: 37px;
padding-top: 0px;
margin-left: -52px;
border-color: black;
}
.bottoneElimina:hover{
background-color:#115401;
border-color :  blue;
}
.bottoneElimina:active{
background-color:#115401;
}
.bottoneElimina:visited{
background-color:#115401;
}
 
.bottoneModifica{
width: 206px;
background-color: #2F800B;
margin: auto;
height: 37px;
padding-top: 0px;
margin-left: -52px;
border-color: black;
}
.bottoneModifica:hover{
background-color: #2F800B;
border-color :  blue;
}
.bottoneModifica:active{
background-color:#2F800B;
}
.bottoneModifica:visited{
background-color:#2F800B;
}

.bottoneAggiungi{
width: 206px;
background-color: #2F800B;
margin: auto;
height: 37px;
padding-top: 0px;
margin-left: -52px;
border-color: black;
}
.bottoneAggiungi:hover{
background-color: #2F800B;
border-color :  blue;
}
.bottoneAggiungi:active{
background-color:#2F800B;
}
.bottoneAggiungi:visited{
background-color:#2F800B;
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
 img{
 margin-top:15px;
 margin-left:15px;
 }
 
 .spazio{margin-left:80px;}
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
      			 <li class="active"><a href="http://<%=Localhost%>:8080/EsteticaMente/ElencoProdotti">Catalogo</a></li>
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
	
	<!-- modulo ricerca -->
	<br>
			<div class="row ">
				<div class="col-sm-3 "></div>
  				<div class="col-sm-6 ricerca bordoSopra bordoSotto bordoSx bordoDx text-center">
  				<br>
  				<form action="ricercaProdotti" name="ricerca" method="post" >
  				<select name="ordinamento" class="ricercaSelect">
   					<option value="1" selected="selected">crescente per nome</option>
  					 <option value="2"> decrescente per nome  </option>
   					<option value="3"> crescente per prezzo  </option>
   					<option value="4"> descrescente per prezzo </option>
  				</select>
					<input class="ricercaInput"type="text" name="nome" value="" placeholder="inserisci nome ...">
					<input type="submit" value="cerca" >
					</form>
					<br>
  				</div>
  				<div class="col-sm-3 "></div>
  			</div>
  	<br><br>
  	<!-- aggiungi prodotto -->
  	<div class="row ">
				<div class="col-sm-1 "></div>
  				<div class="col-sm-11 descrizioneProdotto text-left">
  				<br>
  				<%if("amministratore".equals(ruolo)) {%>
					<a class ="descrizioneProdotto" href="InserisciProdotto.jsp"><b>+ AGGIUNGI PRODOTTO</b></a><br><br>
				<%	}%> 
					<br>
  				</div>
  			</div>
  	
			<%
				Iterator<?> it = lista.iterator();
				while(it.hasNext()) {
					Prodotto pr = (Prodotto) it.next();
			%>
<div class="container-fluid bg-3  "> 
	<div class="row">
	<!-- spazio -->
		<div class="col-sm-1"><br>
  		</div>
  	<!-- contenitore -->
  	<div class="col-sm-10 contenitore bordoSx bordoDx bordoSopra bordoSotto"><br>
  	<div class="row">
	<!-- div immagine -->
  		<div class="col-sm-2 immagineProdotto">
  		
  		<img src=<%= pr.getUrlImmagine() %> alt= <%= pr.getNome() %> class="img-rounded bordoSx bordoDx bordoSopra bordoSotto"  width="200" height="200">
  		<br><br>
  		</div>
  	
  	<!-- div centrale -->
  		<div class="col-sm-6 "><br>
  		<!-- div titolo -->
  			<div class="row ">
  				<div class="col-sm-12 titoloProdotto spazio">
  				<br><b><%= pr.getNome().toUpperCase() %></b>
  				</div>
  			</div>
  		<!-- div descrizione -->
  			<div class="row ">
  				<div class="col-sm-12 descrizioneProdotto spazio">
  				<br><b><%=pr.getDescrizione()%></b><br><br><br>
  				</div>
  			</div>
  		</div>
  	<!-- spazio -->
  	<div class="col-sm-2"><br></div>
  	<!-- div destra -->
  		<div class="col-sm-2"><br>
  		<!-- div 1 -->
  			<div class="row">
  				<div class="col-sm-12 prezzoProdotto">
  				<b>Prezzo <%= pr.getPrezzo() %></b><br>
  				</div>
  			</div>
  		<!-- div 2 -->
  			<div class="row">
  				<div class="col-sm-12 quantitaProdotto">
  				<b>Quantita <%= pr.getQuantita() %></b><br><br>
  				</div>
  			</div>
  			
  		<%if("amministratore".equals(ruolo)){ %>
  			
  				<!-- div 5 -->
  			<div class="row">
  				<div class="col-sm-12  pulsanteModifica">
  					<form action="modificapinit" name="modifica" method="post" >
					<input  type="hidden" name="idP" value=<%= pr.getIdProdotto() %>>
					<br><br><button  class="btn btn-lg btn-primary btn-block bottoneModifica" width ="50px" type="submit"><h5><b>MODIFICA PRODOTTO</b></h5></button>
					
					</form>
  				</div>
  				
  			</div>
  				<!-- div 4 -->
  			<div class="row"><br>
  				<div class="col-sm-12  pulsanteElimina">
  					<form action="EliminaProdotto" name="elimina" method="post" >
					<input type="hidden" name="urlP" value=<%= pr.getUrlImmagine() %>>
					<input type="hidden" name="idP" value=<%= pr.getIdProdotto() %>>
					<br><button  class="btn btn-lg btn-primary btn-block bottoneElimina" width ="50px" type="submit"><h5><b> ELIMINA PRODOTTO</b></h5></button><br><br>
					
					</form>
  				</div>
  			</div>
  			<%}else{ %>
  			<!-- div 3 -->
  			<div class="row">
  				<div class="col-sm-12  pulsanteAggiungi">
  				<!-- Per aggiungere il prodotto al carrello --> 
  				<br>
 					<form action="AggiungiAlCarrello" method="post">
 					<input class="selectNumero text-center" min="1" max=<%=pr.getQuantita()%>   type ="number" value="1" name ="quantita" required>
 					<br><br><button class="btn btn-lg btn-primary btn-block bottoneAggiungi" width ="50px" type="submit"><h5><b>AGGIUNGI AL CARRELLO</b></h5> </button>
 					<input type="hidden" name="id" value="<%=pr.getIdProdotto()%>">
 					<input type="hidden" name="username" value="<%=usern%>">
 					</form><br>
  				</div>
  			<%} %>
  		</div>
  	</div>
  	</div>
  	<!-- spazio -->
		<div class="col-sm-1"><br>
  		</div>
    </div>
</div></div>
<!-- riga bianca -->
<div class="row">
  				<div class="col-sm-12">
  					<br><br>
  				</div>
  			</div>
<% } %>	

<br><br><br><br><br><br>

<footer class="container-fluid text-center">

</footer>
</body>
</html>