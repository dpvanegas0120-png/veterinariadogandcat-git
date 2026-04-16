package com.mycompany.veterinariadogandcat.ModeloDAO;


import com.mycompany.veterinariadogandcat.Conexion.ConexionBD;
import com.mycompany.veterinariadogandcat.Modelo.Cliente;
import java.sql.*;
import java.util.*;



/*Se crea la clase cliente DAO*/
public class ClienteDAO {
    
    /*Se establece la conexion con la BD*/
    private Connection conexion=null;
    private PreparedStatement prest=null;
    private ResultSet res=null;
    
    /*Se crea el método para mostrar los registros de la tabla cliente de la BD*/
    public ArrayList<Cliente> mostrar(){
        
        ArrayList<Cliente> clientelista=new ArrayList<>();
        
        try{
            conexion=ConexionBD.getconexion();
            prest=conexion.prepareStatement("select * from cliente");
            res= prest.executeQuery();
            
            while(res.next()){
                Cliente cl=new Cliente();
                cl.setId_cliente(res.getInt("id_cliente"));
                cl.setNombre(res.getString("nombre"));
                cl.setApellido(res.getString("apellido"));
                cl.setDireccion(res.getString("direccion"));
                cl.setTelefono(res.getString("telefono"));
                cl.setCorreo(res.getString("correo"));
                cl.setNombre_mascota(res.getString("nombre_mascota"));
                cl.setDomicilio(res.getString("domicilio"));
                clientelista.add(cl);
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
        return clientelista;
    }
    
    public Cliente BuscarIdCliente(int id){
        
        Cliente cl=null;
        try{
            conexion=ConexionBD.getconexion();
            String SQL="select * from cliente where id_cliente = ?";
            prest=conexion.prepareStatement(SQL);
            prest.setInt(1, id);
            res= prest.executeQuery();
            
            if(res.next()){
                cl=new Cliente();
                cl.setId_cliente(res.getInt("id_cliente"));
                cl.setNombre(res.getString("nombre"));
                cl.setApellido(res.getString("apellido"));
                cl.setDireccion(res.getString("direccion"));
                cl.setTelefono(res.getString("telefono"));
                cl.setCorreo(res.getString("correo"));
                cl.setNombre_mascota(res.getString("nombre_mascota"));
                cl.setDomicilio(res.getString("domicilio"));
                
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
        return cl;
    }
    
    public int NuevoRegistroCliente(Cliente cl){
        int resp=0;
        try{
            conexion=ConexionBD.getconexion();
            String sql="INSERT INTO cliente(id_cliente,nombre,apellido,direccion,telefono,correo, nombre_mascota,domicilio) values (?,?,?,?,?)";
            prest=conexion.prepareStatement(sql);
            prest.setInt(1, cl.getId_cliente());
            prest.setString(2, cl.getNombre());
            prest.setString(3, cl.getApellido());
            prest.setString(3, cl.getDireccion());
            prest.setString(4, cl.getTelefono());
            prest.setString(5, cl.getCorreo());
            prest.setString(3, cl.getNombre_mascota());
            prest.setString(3, cl.getDomicilio());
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
    
    public int ActualizarRegistroCliente(Cliente cl){
        int resp=0;
        try{
            conexion=ConexionBD.getconexion();
            String sql="UPDATE cliente SET id_cliente=?,nombre=?,apellido=?,direccion=?,telefono=?,correo=?,nombre_mascota=?,domicilio=? WHERE id_cliente=?";
            prest=conexion.prepareStatement(sql);
            prest.setInt(1, cl.getId_cliente());
            prest.setString(2, cl.getNombre());
            prest.setString(3, cl.getApellido());
            prest.setString(4, cl.getDireccion());
            prest.setString(5, cl.getTelefono());
            prest.setString(6, cl.getCorreo());
            prest.setString(7, cl.getNombre_mascota());
            prest.setString(8, cl.getDomicilio());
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
