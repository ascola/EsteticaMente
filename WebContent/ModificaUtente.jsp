<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import="bean.Utente"%>
    <%
	String usern = (String) request.getSession().getAttribute("username");
	String ruolo = (String) request.getSession().getAttribute("ruolo");
	//localhost 127.0.0.1
		String Localhost = "127.0.0.1";
%>
<%

	if(usern == null) {
		response.sendRedirect("./Login.jsp");
		return;
	}
	
	Utente usr = (Utente) request.getSession().getAttribute("Dati");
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
  	function ModuloRegistrazione() {
		/*variabili*/
	var regexp_nome = /[a-zA-z]/;
	var regexp_via = /[a-zA-z]/;
	var regexp_cognome = /[a-zA-z]/;
	var regexp_dataNascita = /([3][0-1]|[0-2][1-9])\/([1][0-2]|[0][1-9])\/(19[0-9]{2}|200[0-1])/;
	var regexp_cittaNascita = /[a-zA-Z]/;
	var regexp_cittaResidenza = /[a-zA-Z]/;
	var regexp_numeroCivico = /[1-9]||[0-9]{1,}/;
	var regexp_cap = /[0-9]{5}/;
	var regexp_username = /[A-Za-z0-9_\-\.]/;
	var nome = document.reg.nome.value;
	var cognome = document.reg.cognome.value;
	var eMail = document.reg.eMail.value;
	var codiceFiscale = document.reg.codiceFiscale.value;
	var dataNascita = document.reg.dataNascita.value;
	var cittaNascita = document.reg.cittaNascita.value;
	var cittaResidenza = document.reg.cittaResidenza.value;
	var via = document.reg.via.value;
	var numeroCivico = document.reg.numeroCivico.value;
	var cap = document.reg.cap.value;
	var username = document.reg.username.value;
	var password1 = document.reg.password1.value;
	var password2 = document.reg.password2.value;
	var cf_control = /[a-z]{6}\d{2}[abcdehlmprst]\d{2}[a-z]\d{3}[a-z]/i;
	var email_reg_exp = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-]{2,})+\.)+([a-zA-Z0-9]{2,})+$/;
	var dataC = new Date();
	
	/*controllo*/
	if((nome == "") || (nome == "undefined")) {
		alert("Campo obbligatorio! Inserire il nome!");
		document.reg.nome.focus();
		return false;
	}else if(!nome.match(regexp_nome) || nome.length>30){
		alert("Formato nome non valido");
		document.reg.nome.focus();
		return false;
	} else if((cognome == "") || (cognome == "undefined")) {
		alert("Campo obbligatorio! Inserire il cognome!");
		document.reg.cognome.focus();
		return false;
	}else if(!cognome.match(regexp_cognome) || cognome.length>30){
		alert("Formato cognome non valido");
		document.reg.cognome.focus();
		return false;
	}else if (!email_reg_exp.test(eMail) || (eMail == "") || (eMail == "undefined") || eMail.length>30) {
        alert("Inserire un indirizzo email corretto.");
        document.reg.eMail.select();
        return false;
    }else if((codiceFiscale.length>16) || (codiceFiscale == "") || (codiceFiscale == "undefined") || (!cf_control.test(codiceFiscale))) {
		alert("Attenzione! Controllare il codice fiscale inserito!");
		document.reg.codiceFiscale.value = "";
		document.reg.codiceFiscale.focus();
		return false;
	}else if(!document.reg.dataNascita.value.match(regexp_dataNascita)){
		alert("Inserire una data di nascita valida nel formato gg/mm/aaaa");
		document.reg.dataNascita.focus();
		return false;
	}/*else if((document.reg.dataNascita.value.substring(2, 3) != '/') ||
			  (document.reg.dataNascita.value.substring(5, 6) != '/') ||
			   isNaN(document.reg.dataNascita.value.substring(0, 2))  ||
			   isNaN(document.reg.dataNascita.value.substring(3, 5))  ||
			   isNaN(document.reg.dataNascita.value.substring(6, 10))) {
		alert("Campo obbligatorio! Inserire la data nel formato gg/mm/aaaa");
		document.reg.dataNascita.value = "";
		document.reg.dataNascita.focus();
		return false;
	} else if(document.reg.dataNascita.value.substring(0, 2) > 31) {
		alert("Inserire un valore idoneo per il giorno della data!");
		document.reg.dataNascita.focus();
		return false;
	} else if(document.reg.dataNascita.value.substring(3, 5) > 12) {
		alert("Inserire un valore idoneo per il mese della data!");
		document.reg.dataNascita.focus();
		return false;
	} else if((document.reg.dataNascita.value.substring(6, 10) < 1900) || 
			  (document.reg.dataNascita.value.substring(6, 10) > (dataC.getFullYear()-18))) {
		alert("Attenzione! L'anno di nascita deve essere compreso tra 1900 e" + (dataC.getFullYear()-18) + "!");
		document.reg.dataNascita.focus();
		return false;
	}*/else if((cittaNascita == "") || (cittaNascita == "undefined")) {
		alert("Campo obbligatorio! Inserire il citta Nascita!");
		document.reg.cittaNascita.focus();
		return false;
	}else if(!cittaNascita.match(regexp_cittaNascita) || cittaNascita.length>40){
		alert("Città di nascita in formato non valido");
		document.reg.cittaNascita.focus();
		return false;
	}else if((cittaResidenza == "") || (cittaResidenza == "undefined")) {
		alert("Campo obbligatorio! Inserire il citta Residenza!");
		document.reg.cittaResidenza.focus();
		return false;
	}else if(!cittaResidenza.match(regexp_cittaResidenza) || cittaResidenza.length>40){
		alert("Città di residenza in formato non valido");
		document.reg.cittaResidenza.focus();
		return false;
	}else if((via == "") || (via == "undefined")) {
		alert("Campo obbligatorio! Inserire il via!");
		document.reg.via.focus();
		return false;
	}else if(!via.match(regexp_via) || via.length>16){
		alert("Formato errato del campo via");
		document.reg.via.focus();
		return false;
	}else if((numeroCivico == "") || (numeroCivico == "undefined")) {
		alert("Campo obbligatorio! Inserire il numero Civico!");
		document.reg.numeroCivico.focus();
		return false;
	}else if(!numeroCivico.match(regexp_numeroCivico) || numeroCivico.length>4){
		alert("Ricontrollare il numero civico");
		document.reg.numeroCivico.focus();
		return false;
	}else if((cap == "") || (cap == "undefined")) {
		alert("Campo obbligatorio! Inserire il cap!");
		document.reg.cap.focus();
		return false;
	}else if(!cap.match(regexp_cap) || cap.length>11){
		alert("Cap non valido.");
		document.reg.cap.focus();
		return false;
	} else if((username == "") || (username == "undefined")) {
		alert("Attenzione! Controllare l'username!");
		document.reg.username.value = "";
		document.reg.username.focus();
		return false;
	}else if(!username.match(regexp_username) || username.length>30){
		alert("Username non valido");
		document.reg.username.focus();
		return false;
		
	} else if((password1 == "") || (password1 == "undefined") || password1.length>30) {
		alert("Attenzione! Controllare la password!");
		document.reg.password1.value = "";
		document.reg.password1.focus();
		return false;
	} else if((password2 == "") || (password2 == "undefined") || password2.length>30) {
		alert("Attenzione! Controllare il reinserimento della password!");
		document.reg.password2.value = "";
		document.reg.password2.focus();
		return false;
	} else if(password1 != password2) {
		alert("Attenzione! Le password non sono uguali!");
		document.reg.password1.value = "";
		document.reg.password2.value = "";
		document.reg.password2.focus();
		return false;
	} else {
		return true;
	}
	
	
	/*fine funzione*/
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
	 min-height:940px;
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
width: 210px;
background-color:#2F800B;
margin :auto;
}
.bottone:hover{
background-color: #2F800B;
border-color :  blue;
}
.bottone:active{
background-color:#2F800B;
}
.bottone:visited{
background-color:#2F800B;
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
       			<li ><a href="http://<%=Localhost%>:8080/EsteticaMente/Registrazione.jsp"><span class="glyphicon glyphicon-user"></span> Registrati</a></li>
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
  <div class="col-sm-4"></div>
    <div class="col-sm-4 "><div class="alert alert-info">
  <strong>info!</strong> Da qui puoi modificare i dati anagrafici </div>
  <br><br>
</div>

     <div class="col-sm-3"></div>
     </div>
  <div class="row">
  <div class="col-sm-3"></div>
  <div class="col-sm-1 reg lista1"></div>
    <div class="col-sm-4  reg">
      
      <form action="ModificaUtente2" onSubmit="return  ModuloRegistrazione()" name="reg" method="post" >
				<fieldset>
					<legend><br><br>Modifica dati anagrafici</legend>
					
					Nome: <input type="text" name="nome" value= <%= usr.getNome() %> /><br><br>
					Cognome: <input type="text" name="cognome" value= <%= usr.getCognome() %> /><br><br>
					e-Mail: <input type="text" name="eMail" value= <%= usr.geteMail() %> /><br><br>
					Codice Fiscale: <input type="text" name="codiceFiscale" value= <%= usr.getCodiceFiscale() %> /><br><br>
					Data di nascita: <input type="text" name="dataNascita" value= <%= usr.getDataNascita() %>/><br><br>
					CittaNascita: <input type="text" name="cittaNascita" value= <%= usr.getCittaNascita() %> /><br><br>
					CittaResidenza: <input type="text" name="cittaResidenza" value= <%= usr.getCittaResidenza() %> /><br><br>
					Via: <input type="text" name="via" value= <%= usr.getVia() %>/><br><br>
					numero Civico: <input type="number" value= <%= usr.getNumeroCivico() %> name="numeroCivico" /><br><br>
					CAP: <input type="number" value= <%= usr.getCap() %> name="cap" /><br><br>
					
				</fieldset>
				<fieldset>
					<legend>Dati utente</legend>
					Username: <input type="text" name="username" value= <%= usr.getUsername() %> /><br><br>
					Password: <input type="password" name="password1" value= <%= usr.getPassword() %> /><br><br>
					Reinserisci password: <input type="password" name="password2" value=<%= usr.getPassword() %> /><br><br>
				</fieldset><br>
				<br><br><button  class="btn btn-lg btn-primary btn-block bottone"  type="submit"> MODIFICA DATI</button><br><br>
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