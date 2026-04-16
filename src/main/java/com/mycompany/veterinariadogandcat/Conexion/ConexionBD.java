package com.mycompany.veterinariadogandcat.Conexion;


import java.sql.*;
import java.util.*;

/* Aqui se crea la ruta donde se realiza la conexión con mysql*/

public class ConexionBD {

private static final String url="jdbc:mysql://localhost:3306/bd_vetdogandcat";
private static final String user="root";
private static final String pass="0120";

public static Connection getconexio(){
    Connection conex=null;
    
    try{
        Class.forName ("com.msql.cj.jdbc.Driver");
        conex=DriverManager.getConnection(url,user,pass);
        System.out.println("Conexion establecida");
        }
    
    catch(Exception e){
        e.printStackTrace();
    }
    return conex;
}
    
    public static void Cerrar(Connection conex) throws SQLException{
    conex.close();
    }

    public static Connection getconexion() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    public static Connection getconex() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
    

    
    
    
    
    
    
    
    
    
    
    
    
}