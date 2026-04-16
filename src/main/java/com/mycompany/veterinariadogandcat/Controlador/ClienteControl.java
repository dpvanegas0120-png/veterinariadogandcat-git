
package com.mycompany.veterinariadogandcat.Controlador;

import com.mycompany.veterinariadogandcat.Modelo.Cliente;
import com.mycompany.veterinariadogandcat.ModeloDAO.ClienteDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import static jdk.vm.ci.meta.JavaKind.Int;

public class ClienteControl extends HttpServlet {

    private final String LisCl= "Vista/Consultar.jsp";
    private final String NewCl= "Vista/NuevoCliente.jsp";
    private final String ModCl="Vista/BuscarIdCliente.jsp";
    
    private ClienteDAO cldao=new ClienteDAO();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String opcion=request.getParameter("opcion");
        
        switch(opcion){
            case "consultar":
                consultar(request, response);
                break;
            case "nuevocliente":
                nuevocliente(request, response);
                break;
            case "registrarcliente":
                registrocliente(request, response);
                break;
            case "buscar":
                buscarcliente(request, response);
                break;
            case "modificarcliente":
                modificarcliente(request, response);
                break;
            default:
                throw new AssertionError();
        }
        
    }
    
    protected void consultar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        request.setAttribute("clientes", cldao.mostrar());
        request.getRequestDispatcher(LisCl).forward(request, response) ;
    }
       
    private void nuevocliente(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException{
        
        request.setAttribute("cliente", new Cliente());
        request.getRequestDispatcher(NewCl).forward(request, response);
    }

    private void registrocliente(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
        
        Cliente cl =new Cliente();
        cl.setId_cliente(Integer.parseInt(request.getParameter("identificacion")));
        cl.setNombre(request.getParameter("nombres"));
        cl.setApellido(request.getParameter("apellidos"));
        cl.setDireccion(request.getParameter("direccion"));
        cl.setTelefono(request.getParameter("telefono"));
        cl.setCorreo(request.getParameter("correo"));
        cl.setNombre_mascota(request.getParameter("nombre_mascota"));
        cl.setDomicilio(request.getParameter("domicilio"));
        /*cldao.NuevoCliente(cl);*/
        int res;
        String idc=request.getParameter("idc");
        if (idc.equals("nuevo")){
            res=cldao.NuevoRegistroCliente(cl);
        }
        else{
            res=cldao.ActualizarRegistroCliente(cl);
        }
        if (res>0){
            response.sendRedirect("ClienteControl?opcion=consultar");
        }
        else{
            request.setAttribute("cliente", cl);
            request.getRequestDispatcher(NewCl).forward(request,response) ;
        }
    }
    
    private void buscarcliente(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
        
        request.getRequestDispatcher(ModCl).forward(request, response);

    }
    
    private void modificarcliente(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
              
        int id_cliente=Integer.parseInt(request.getParameter("idbuscar"));               
        Cliente cl = (Cliente) cldao.BuscarIdCliente(id_cliente);
        
        if(cl!=null){
            request.setAttribute("cliente", cl);
            request.getRequestDispatcher(NewCl).forward(request, response);
        }
    }

    
     // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

   

    
}

