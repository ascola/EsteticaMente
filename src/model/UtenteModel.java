package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

import bean.Utente;

public class UtenteModel {
	
	private static DataSource ds;

	static {
		try {
			Context initCtx = new InitialContext();
			Context envCtx = (Context) initCtx.lookup("java:comp/env");

			ds = (DataSource) envCtx.lookup("jdbc/fiorazon1");

		} catch (NamingException e) {
			System.out.println("Error:" + e.getMessage());
		}
	}
//__________________________________________________________________________________________________
	public synchronized Utente returnInfo(String username) throws SQLException {
		Connection conn = null;
		PreparedStatement preparedStatement = null;
		Utente usr = new Utente();
		
		String selectSQL = "select * from utente where username = ?";
		
		try {
			conn = ds.getConnection();
			preparedStatement = conn.prepareStatement(selectSQL);
			preparedStatement.setString(1, username);

			ResultSet rs = preparedStatement.executeQuery();
			
			while(rs.next()) {
				usr.setRuolo(rs.getString("ruolo"));
				usr.setNome(rs.getString("nome"));
				usr.setCognome(rs.getString("cognome"));
				usr.seteMail(rs.getString("eMail"));
				usr.setCodiceFiscale(rs.getString("codiceFiscale"));
				usr.setDataNascita(rs.getString("dataNascita"));
				usr.setCittaNascita(rs.getString("cittaNascita"));
				usr.setCittaResidenza(rs.getString("cittaResidenza"));
				usr.setVia(rs.getString("via"));
				usr.setNumeroCivico(rs.getInt("numeroCivico"));
				usr.setCap(rs.getInt("cap"));
				usr.setUsername(rs.getString("username"));
				usr.setPassword(rs.getString("password"));
			}

		} finally {
			try {
				if (preparedStatement != null)
					preparedStatement.close();
			} finally {
				if (conn != null)
					conn.close();
			}
		}
		return usr;
	}
	//__________________________________________________________________________________________
	public synchronized boolean controllUser(String username) throws SQLException {
		Connection conn = null;
		PreparedStatement preparedStatement1 = null;
		String selectSQL = "select username from utente where username = ?";
		
		try {
			conn = ds.getConnection();
			preparedStatement1 = conn.prepareStatement(selectSQL);
			preparedStatement1.setString(1, username);
			
			ResultSet rs = preparedStatement1.executeQuery();
			if(rs.next() == true) {
				return true;
			}else{
				return false;
			}
			
			

		} finally {
			try {
				if (preparedStatement1 != null ) {
					preparedStatement1.close();
				}
			} finally {
				if (conn != null)
					conn.close();
			}
		} 
	}
//______________________________________________________________________________________
	public synchronized void ModificaUtente(Utente usr,String username) throws SQLException {
		Connection conn = null;

		PreparedStatement preparedStatement5 = null;
		
		String SQL5 = " UPDATE utente SET nome = ?, cognome = ?, eMail = ?, codiceFiscale = ?,"
				+ " dataNascita = ?, cittaNascita = ?, cittaResidenza = ?, via = ?, numeroCivico = ?,"
				+ " cap = ?, password = ? WHERE username = ?";
		
		
		try {
			conn = ds.getConnection();
									
									
								preparedStatement5 = conn.prepareStatement(SQL5);
								preparedStatement5.setString(1, usr.getNome());
								preparedStatement5.setString(2, usr.getCognome());
								preparedStatement5.setString(3, usr.geteMail());
								preparedStatement5.setString(4, usr.getCodiceFiscale());
								preparedStatement5.setString(5, usr.getDataNascita());
								preparedStatement5.setString(6, usr.getCittaNascita());
								preparedStatement5.setString(7, usr.getCittaResidenza());
								preparedStatement5.setString(8, usr.getVia());
								preparedStatement5.setInt(9, usr.getNumeroCivico());
								preparedStatement5.setInt(10, usr.getCap());
								preparedStatement5.setString(11, usr.getPassword());
								preparedStatement5.setString(12, username);
									preparedStatement5.execute();
									
			} finally {
			try {
				if (preparedStatement5 != null ) {
					preparedStatement5.close();
				}
			} finally {
				if (conn != null)
					conn.close();
				
			}
		} 
	}
//_________________________________________________________________________________________________
	//devo ridimensionare file era stato modificato ma le modifiche sono andate perse
	public synchronized boolean eliminaUtente(String username) throws SQLException {
		Connection conn = null;
		
		PreparedStatement preparedStatement7 = null;
		boolean eliminazione= false;
		
		String SQL7 = " DELETE FROM utente WHERE username = ? and ruolo = ?";
		
		
	
		
		try {
			conn = ds.getConnection();
			
			preparedStatement7 = conn.prepareStatement(SQL7);
			preparedStatement7.setString(1, username);
			preparedStatement7.setString(2, "utente");
				preparedStatement7.execute();
				
				eliminazione= true;
				
		}catch (SQLException e){
			eliminazione = false;
			System.out.println("Info sulla SQLException:\n");
			while (e != null) {
			System.out.println("Message:" + e.getMessage ());
			System.out.println("SQLState:" + e.getSQLState ());
			System.out.println("ErrorCode:" + e.getErrorCode ());
			e = e.getNextException();
				}
			} finally {
			try {
				
										if (preparedStatement7 != null ) {
											preparedStatement7.close();
										}
									
			} finally {
				if (conn != null)
					conn.close();
				
			}
		} 
		
		return eliminazione;
	}
//__________________________________________________________________________________________________
	public synchronized void ModificaAccount(Utente usr,String username) throws SQLException {
		Connection conn = null;
		
		PreparedStatement preparedStatement5 = null;
		
		String SQL5 = " UPDATE utente SET nome = ?, cognome = ?, eMail = ?, codiceFiscale = ?,"
				+ " dataNascita = ?, cittaNascita = ?, cittaResidenza = ?, via = ?, numeroCivico = ?,"
				+ " cap = ?, username = ?, password = ? WHERE username = ?";
		
		try {
			conn = ds.getConnection();
			
							//modifica di utente
								preparedStatement5 = conn.prepareStatement(SQL5);
								preparedStatement5.setString(1, usr.getNome());
								preparedStatement5.setString(2, usr.getCognome());
								preparedStatement5.setString(3, usr.geteMail());
								preparedStatement5.setString(4, usr.getCodiceFiscale());
								preparedStatement5.setString(5, usr.getDataNascita());
								preparedStatement5.setString(6, usr.getCittaNascita());
								preparedStatement5.setString(7, usr.getCittaResidenza());
								preparedStatement5.setString(8, usr.getVia());
								preparedStatement5.setInt(9, usr.getNumeroCivico());
								preparedStatement5.setInt(10, usr.getCap());
								preparedStatement5.setString(11, usr.getUsername());
								preparedStatement5.setString(12, usr.getPassword());
								preparedStatement5.setString(13, username);
									preparedStatement5.execute();
									
									
		}catch (SQLException e){
			System.out.println("Info sulla SQLException:\n");
			while (e != null) {
			System.out.println("Message:" + e.getMessage ());
			System.out.println("SQLState:" + e.getSQLState ());
			System.out.println("ErrorCode:" + e.getErrorCode ());
			e = e.getNextException();
				}
			} finally {
			try {
				
								if (preparedStatement5 != null ) {
									preparedStatement5.close();
									} 
			} finally {
				if (conn != null)
					conn.close();
				
			}
		} 
	}
	//_________________________________________________________________________________________________
	public synchronized String verifyAccess(String username, String password) throws SQLException {
		Connection conn = null;
		PreparedStatement preparedStatement = null;
		
		//variabili
		String ruolo = null;
		
		String selectSQL = "select ruolo from utente where username = ? and password = ? ";
		
		try {
			conn = ds.getConnection();
			preparedStatement = conn.prepareStatement(selectSQL);
			preparedStatement.setString(1, username);
			preparedStatement.setString(2, password);

			ResultSet rs = preparedStatement.executeQuery();
			
			while(rs.next()) {
				ruolo = rs.getString("ruolo");
			}

		} finally {
			try {
				if (preparedStatement != null)
					preparedStatement.close();
			} finally {
				if (conn != null)
					conn.close();
			}
		}
		return ruolo;
	}
	//_________________________________________________________________________________________________
	public synchronized void InsertUser(Utente usr) throws SQLException {
		Connection conn = null;
		PreparedStatement preparedStatement1 = null, preparedStatement2 = null,preparedStatement3 = null;
		
		String insertSQL = "insert into utente (ruolo,nome,cognome,eMail,codiceFiscale,dataNascita,"
				+ "cittaNascita,cittaResidenza,via,numeroCivico,cap,username,password)"
				+ "values(?,?,?,?,?,?,?,?,?,?,?,?,?)";
		String selectSQL = "select username from utente where username = ?";
		String carrelloSQL ="insert into carrello(utentecarrello) values  (?)";
		try {
			conn = ds.getConnection();
			preparedStatement1 = conn.prepareStatement(selectSQL);
			preparedStatement1.setString(1, usr.getUsername());
			
			ResultSet rs = preparedStatement1.executeQuery();
			if(rs.next() == true) {
				throw new SQLException();
				
			}

			preparedStatement2 = conn.prepareStatement(insertSQL);
			preparedStatement2.setString(1, usr.getRuolo());
			preparedStatement2.setString(2, usr.getNome());
			preparedStatement2.setString(3, usr.getCognome());
			preparedStatement2.setString(4, usr.geteMail());
			preparedStatement2.setString(5, usr.getCodiceFiscale());
			preparedStatement2.setString(6, usr.getDataNascita());
			preparedStatement2.setString(7, usr.getCittaNascita());
			preparedStatement2.setString(8, usr.getCittaResidenza());
			preparedStatement2.setString(9, usr.getVia());
			preparedStatement2.setInt(10, usr.getNumeroCivico());
			preparedStatement2.setInt(11, usr.getCap());
			preparedStatement2.setString(12, usr.getUsername());
			preparedStatement2.setString(13, usr.getPassword());
			
			preparedStatement2.executeUpdate();
			
			//System.out.println("creato utente");
			preparedStatement3 = conn.prepareStatement(carrelloSQL);
			preparedStatement3.setString (1,(String)usr.getUsername());
			preparedStatement3.executeUpdate();
			//System.out.println("creato carrello "+usr.getUsername());
		}catch(SQLException e){
			e.printStackTrace();
		} finally {
			try {
				if (preparedStatement1 != null && preparedStatement2 != null && preparedStatement3 != null) {
					preparedStatement3.close();
					preparedStatement2.close();
					preparedStatement1.close();
				}
			} finally {
				if (conn != null)
					conn.close();
			}
		} 
	}
	//__________________________________________________________________________________________
}
