package servlet;

import java.io.IOException;

import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import bean.Prodotto;
import model.CarrelloModel;



@WebServlet("/AggiungiAlCarrello")
public class AggiungiAlCarrello extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	static CarrelloModel model = new CarrelloModel();
	String jsp = null;
	String rinomina= null ;
	int idProdotto =0,quantita=0;
	

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException  {

		//servono username - quantita e id prodotto
		String username = (String) request.getSession().getAttribute("username");
		idProdotto = (Integer.parseInt(request.getParameter("id")));
		quantita =	(Integer.parseInt(request.getParameter("quantita")));

		try {
			model.aggiungiProdottoCarrello(username, idProdotto, quantita);
			jsp = "/visualizzaCarrello";
		} catch(SQLException e) {
			jsp = "/DatabaseErrore.jsp";
		}
			
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher(jsp);
		dispatcher.forward(request, response);
	}
		
}

