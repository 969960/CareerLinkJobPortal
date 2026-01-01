package com.company.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company.dao.CompanyDAO;
import com.company.model.C_User;
import com.employee.dao.DBConnection;
import com.login.DAO.LoginDAO;

@WebServlet({
    "/newCompany", "/insertCompany", "/deleteCompany",
    "/editCompany", "/updateCompany", "/listCompany",
    "/companyReg", "/editCompanyProfile", "/changeCompanyPassword"
})
public class CompanyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private CompanyDAO companyDAO;
    private LoginDAO loginDAO;

    @Override
    public void init() throws ServletException {
        companyDAO = new CompanyDAO();
        loginDAO = new LoginDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getServletPath();

        try {
            switch (action) {
                case "/newCompany":
                    showNewForm(request, response);
                    break;
                case "/insertCompany":
                    insertCompany(request, response);
                    break;
                case "/deleteCompany":
                    deleteCompany(request, response);
                    break;
                case "/editCompany":
                    showEditForm(request, response);
                    break;
                case "/updateCompany":
                    updateCompany(request, response);
                    break;
                case "/listCompany":
                    listCompany(request, response);
                    break;
                case "/changeCompanyPassword":
                    changeCompanyPassword(request, response);
                    break;
                default:
                    listCompany(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    
    
    // ✅ Show new registration form
  private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("companyReg.jsp").forward(request, response);
    }

  
    // ✅ Insert new company record
  private void insertCompany(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        C_User c = new C_User();
        c.setName(request.getParameter("CName"));
        c.setAddress(request.getParameter("CAddress"));
        c.setPost(request.getParameter("CPost"));
        c.setCriteria(request.getParameter("CCriteria"));
        c.setUsername(request.getParameter("CUsername"));
        c.setEmail(request.getParameter("CEmail"));
        c.setContact(request.getParameter("CContact"));
        c.setCutOff(request.getParameter("CCutoff"));
        c.setACutOff(request.getParameter("ACutoff"));
        c.setLastDate(request.getParameter("LastDate"));
        c.setPassword(request.getParameter("CPassword"));

        if (companyDAO.isUsernameExists(c.getUsername())) {
            response.sendRedirect("Company_Registration.jsp?register=exists");
            return;
        }

        boolean inserted = companyDAO.insertCompany(c);

        if (inserted) {
            loginDAO.insertLogin(c.getUsername(), c.getPassword(), "c"); // ✅ instance call
            response.sendRedirect("Login.jsp?registered=1");
        } else {
            response.getWriter().println("<h3 style='color:red'>Company registration failed!</h3>");
        }


    }

  
  private void updateCompany(HttpServletRequest request, HttpServletResponse response)
	        throws Exception {
	    HttpSession session = request.getSession(false);
	    String sessionUsername = (session != null) ? (String) session.getAttribute("username") : null;

	    if(sessionUsername == null) {
	        response.sendRedirect("Login.jsp");
	        return;
	    }

	    // Fetch old company details
	    C_User oldCompany = companyDAO.getCompanyByUsername(sessionUsername);
	    if (oldCompany == null) {
	        response.sendRedirect("Company_edit_profile.jsp?success=0&msg=Company not found");
	        return;
	    }
	    String oldCompanyName = oldCompany.getName();

	    C_User c = new C_User();
	    c.setUsername(sessionUsername);
	    c.setName(request.getParameter("CName"));
	    c.setAddress(request.getParameter("CAddress"));
	    c.setPost(request.getParameter("CPost"));
	    c.setCriteria(request.getParameter("CCriteria"));
	    c.setEmail(request.getParameter("CEmail"));
	    c.setContact(request.getParameter("CContact"));
	    c.setCutOff(request.getParameter("CCutoff"));
	    c.setACutOff(request.getParameter("ACutoff"));
	    c.setLastDate(request.getParameter("LastDate"));

	    boolean updated = companyDAO.updateCompany(c, oldCompanyName);
	    if (updated) {
	        session.setAttribute("CName", c.getName());
	        response.sendRedirect("Company_edit_profile.jsp?success=1");
	    } else {
	        response.sendRedirect("Company_edit_profile.jsp?success=0");
	    }
	}



  
    // ✅ Delete company
  private void deleteCompany(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        String username = request.getParameter("username");
        boolean deleted = companyDAO.deleteCompany(username);
        if (deleted) {
            response.sendRedirect("listCompany");
        } else {
            response.getWriter().println("<h3 style='color:red'>Delete failed!</h3>");
        }
    }

  
    // ✅ Show edit form
  private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        String username = request.getParameter("username");
        C_User existingCompany = companyDAO.getCompanyByUsername(username);
        request.setAttribute("company", existingCompany);
        request.getRequestDispatcher("Company_edit_profile.jsp").forward(request, response);
    }

  
    // ✅ List all companies
  private void listCompany(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        request.setAttribute("companyList", companyDAO.listAllCompanies());
   //  request.getRequestDispatcher("company-list.jsp").forward(request, response);
        request.getRequestDispatcher("ManageCompanies.jsp").forward(request, response);
    }

  
    // ✅ Change Company Password
  private void changeCompanyPassword(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Login.jsp?msg=Please login first");
            return;
        }

        String username = (String) session.getAttribute("username");
        String oldPassword = request.getParameter("oldPassword").trim();
        String newPassword = request.getParameter("newPassword").trim();
        String confirmPassword = request.getParameter("confirmPassword").trim();

        try (Connection con = DBConnection.getConnection()) {

            //Verify old password
            String checkSql = "SELECT password FROM Login WHERE username=?";
            try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                ps.setString(1, username);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        String currentPassword = rs.getString("password").trim();

                        if (!currentPassword.equals(oldPassword)) {
                            response.sendRedirect("Company_Change_Password.jsp?msg=Old password is incorrect");
                            return;
                        }
                    } else {
                        response.sendRedirect("Company_Change_Password.jsp?msg=User not found");
                        return;
                    }
                }
            }
            if (!newPassword.equals(confirmPassword)) {
                response.sendRedirect("Company_Change_Password.jsp?msg=New password and confirm password do not match");
                return;
            }

            //  Update new password
  String updateSql = "UPDATE Login SET password=? WHERE username=?";
            try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                ps.setString(1, newPassword);
                ps.setString(2, username);
                int rows = ps.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect("Company_Change_Password.jsp?msg=Password updated successfully");
                } else {
                    response.sendRedirect("Company_Change_Password.jsp?msg=Failed to update password");
                }
            }
            String updateSqlcom = "UPDATE Com SET CPassword=? WHERE CUsername=?";
            try (PreparedStatement ps = con.prepareStatement(updateSqlcom)) {
                ps.setString(1, newPassword);
                ps.setString(2, username);
                int rows = ps.executeUpdate();

                if (rows > 0) {
                    System.out.println("✅ Com table password updated successfully");
                } else {
                    System.out.println("⚠️ Com table password update failed");
                }
            }
        }
    }
}
