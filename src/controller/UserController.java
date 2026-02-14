/*package controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.text.ParseException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.UseryDao;
import model.User;
*/
/**
 * Servlet implementation class UserController
 */
/*
@WebServlet("/UserController")
public class UserController extends HttpServlet {
	private static final long serialVersionUID = 1L;
    private static String INSERT_OR_EDIT = "/editUser.jsp";
    private static String LIST_USER = "/ListarUser.jsp";
    private UseryDao dao;

    public UserController() {
        super();
        dao = new UseryDao();
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 String forward="";
	        String action = request.getParameter("action");

	        if (action.equalsIgnoreCase("delete")){
	            int userId = Integer.parseInt(request.getParameter("idusers"));
	            dao.deleteUser(userId);
	            forward = LIST_USER;
	            request.setAttribute("users", UseryDao.getAllUsers());    
	        } else if (action.equalsIgnoreCase("edit")){
	            forward = INSERT_OR_EDIT;
	            int userId = Integer.parseInt(request.getParameter("idusers"));
	            User user = dao.getUserById(userId);
	            request.setAttribute("user", user);
	        } else if (action.equalsIgnoreCase("listUser")){
	            forward = LIST_USER;
	            request.setAttribute("users", UseryDao.getAllUsers());
	        } else {
	            forward = INSERT_OR_EDIT;
	        }

	        RequestDispatcher view = request.getRequestDispatcher(forward);
	        view.forward(request, response);
	}
*/

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
/*
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setUserlastname(request.getParameter("userlastName"));
        try {
            Date userrg = new SimpleDateFormat("yyyy-MM-dd").parse(request.getParameter("userrg"));
            user.setUserrg(userrg);
        } catch (ParseException e) {
            e.printStackTrace();
        }
        user.setUsercode(request.getParameter("usercode"));
        String idusers = request.getParameter("idusers");
        if(idusers == null || idusers.isEmpty())
        {
            dao.addUser(user);
        }
        else
        {
            user.setIdusers(Integer.parseInt(idusers));
            dao.updateUser(user);
        }
        RequestDispatcher view = request.getRequestDispatcher(LIST_USER);
        request.setAttribute("users", dao.getAllUsers());
        view.forward(request, response);

	}

}
*/
