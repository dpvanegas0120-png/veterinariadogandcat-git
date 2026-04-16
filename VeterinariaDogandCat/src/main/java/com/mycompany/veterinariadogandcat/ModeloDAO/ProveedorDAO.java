/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.veterinariadogandcat.ModeloDAO;

import com.mycompany.veterinariadogandcat.Conexion.ConexionBD;
import com.mycompany.veterinariadogandcat.Modelo.Cliente;
import com.mycompany.veterinariadogandcat.Modelo.Proveedor;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

/*Se crea la clase proveedor DAO*/
public class ProveedorDAO {
    
   /*Se establece la conexion con la BD*/
    private Connection conexion=null;
    private PreparedStatement prest=null;
    private ResultSet res=null;
    
    /*Se crea el método para mostrar los registros de la tabla proveedor de la BD*/
    public ArrayList<Proveedor> mostrar(){
        
        ArrayList<Proveedor> proveedorlista=new ArrayList<>();
        
        try{
            conexion=ConexionBD.getconexion();
            prest=conexion.prepareStatement("select * from proveedor");
            res= prest.executeQuery();
            
            while(res.next()){
                Proveedor pr=new Proveedor();
                pr.setId_proveedor(res.getInt("id_proveedor"));
                pr.setRazon_social(res.getString("razon_social"));
                pr.setDireccion(res.getString("direccion"));
                pr.setTelefono(res.getString("telefono"));
                pr.setCorreo(res.getString("correo"));
                proveedorlista.add(pr);
            }
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        finally{
            try{
                if (conexion!=null){
                    conexion.close();
                }
                if (prest!=null){
                    prest.close();
                }
                if (res!=null){
                    res.close();
                }
            }
            
            catch(SQLException e){
                e.printStackTrace();
            }
        }
        return proveedorlista;
    }
    
    public Proveedor BuscarIdProveedor(int id){
        
        Proveedor pr=null;
        try{
            conexion=ConexionBD.getconexion();
            String SQL="select * from proveedor where id_proveedor = ?";
            prest=conexion.prepareStatement(SQL);
            prest.setInt(1, id);
            res= prest.executeQuery();
            
            if(res.next()){
                pr=new Proveedor();
                pr.setId_proveedor(res.getInt("id_proveedor"));
                pr.setRazon_social(res.getString("razon_social"));
                pr.setDireccion(res.getString("direccion"));
                pr.setTelefono(res.getString("telefono"));
                pr.setCorreo(res.getString("correo"));
                               
            }
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        finally{
            try{
                if (conexion!=null){
                    conexion.close();
                }
                if (prest!=null){
                    prest.close();
                }
                if (res!=null){
                    res.close();
                }
            }
            
            catch(SQLException e){
                e.printStackTrace();
            }
        }
        return pr;
    }
    
    public int NuevoRegistroProveedor(Proveedor pr){
        int resp=0;
        try{
            conexion=ConexionBD.getconexion();
            String sql="INSERT INTO proveedor(id_proveedor,razon_social,direccion,telefono,correo) values (?,?,?,?,?)";
            prest=conexion.prepareStatement(sql);
            prest.setInt(1, pr.getId_Proveedor());
            prest.setString(2, pr.getRazon_social());
            prest.setString(3, pr.getDireccion());
            prest.setString(4, pr.getTelefono());
            prest.setString(5, pr.getCorreo());
            resp=prest.executeUpdate();
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        finally{
            try{
                if (conexion!=null){
                    conexion.close();
                }
                if (prest!=null){
                    prest.close();
                }                
            }
             catch(SQLException e){
                e.printStackTrace();
            }
        }
        return resp;
    }
    
    public int ActualizarRegistroProveedor(Proveedor pr){
        int resp=0;
        try{
            conexion=ConexionBD.getconexion();
            String sql="UPDATE proveedor SET id_proveedor=?,razon_social=?,direccion=?,telefono=?,correo=? WHERE id_cliente=?";
            prest=conexion.prepareStatement(sql);
            prest.setInt(1, pr.getId_Proveedor());
            prest.setString(2, pr.getRazon_social());
            prest.setString(3, pr.getDireccion());
            prest.setString(4, pr.getTelefono());
            prest.setString(5, pr.getCorreo());
            resp=prest.executeUpdate();
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        finally{
            try{
                if (conexion!=null){
                    conexion.close();
                }
                if (prest!=null){
                    prest.close();
                }                
           }
        catch(SQLException e){
            e.printStackTrace();
        }
        }
        return resp;
    }
}   
    

    
