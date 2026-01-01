package com.employee.web;

import com.employee.dao.DBConnection;
import com.employee.dao.registrationDAO;
import com.employee.model.user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

@WebServlet({
        "/newUser", "/insertUser", "/deleteUser",
        "/editUser", "/updateUser", "/listUser"
})
public class UserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private registrationDAO registrationDAO;

    @Override
    public void init() throws ServletException {
        registrationDAO = new registrationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();

        try {
            switch (action) {
                case "/newUser":
                    request.getRequestDispatcher("userReg.jsp").forward(request, response);
                    break;
                case "/insertUser":
                    insertUser(request, response);
                    break;
                case "/deleteUser":
                    deleteUser(request, response);
                    break;
                case "/editUser":
                    showEditForm(request, response);
                    break;
                case "/updateUser":
                    updateUser(request, response);
                    break;
                case "/listUser":
                    listUser(request, response);
                    break;
                default:
                    listUser(request, response);
            }
        } catch (Exception e) {
            response.getWriter().println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void insertUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        user u = getUserFromRequest(request, true);  // read all form fields

        // ✅ Check username in Login table
        if (registrationDAO.isUsernameExists(u.getUsername())) {
            response.sendRedirect("Registration.jsp?register=exists");
            return;
        }

        boolean inserted = registrationDAO.insertUser(u);

        if   (inserted) {
            response.sendRedirect("Login.jsp?register=success");
        } else {
            response.sendRedirect("Registration.jsp?register=fail");
        }
    }


    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        user u = registrationDAO.getUserByUsername(username);

        if (u == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        // Fetch Experienced details if applicable
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM Experienced WHERE Username=?")) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    u.setExperience(rs.getInt("ExpYears"));
                    u.setCompany(rs.getString("Company"));
                    u.setDesignation(rs.getString("Designation"));
                    u.setSalary(rs.getDouble("Salary"));
                    u.setCompanyAddress(rs.getString("ComAddress"));
                    u.setCategory("Experienced");
                } else {
                    u.setCategory("Fresher");
                }
            }
        }

        request.setAttribute("user", u);
        request.getRequestDispatcher("Registration_EditProfile.jsp").forward(request, response);
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        user u = getUserFromRequest(request, false);
        u.setUsername(username); // Ensure logged-in user

        boolean updated = registrationDAO.updateUser(u);

        // Redirect to home page with message
        response.sendRedirect("Employee_Home_Page.jsp?update=" + (updated ? "success" : "fail"));
    }

    private void listUser(HttpServletRequest request, HttpServletResponse response) throws Exception {
        List<user> userList = registrationDAO.listAllUsers();
        request.setAttribute("userList", userList);
//        request.getRequestDispatcher("user-list.jsp").forward(request, response);
        request.getRequestDispatcher("ManageCandidates.jsp").forward(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String username = request.getParameter("username");
        if (username != null && !username.trim().isEmpty()) {
            registrationDAO.deleteUser(username);
        }
        response.sendRedirect("listUser");
        response.sendRedirect("ManageCandidates.jsp");
    }

    private user getUserFromRequest(HttpServletRequest request, boolean isInsert) {
        user u = new user();
        u.setName(request.getParameter("name"));
        u.setPassword(request.getParameter("password"));
        u.setGender(request.getParameter("gender"));
        u.setDob(request.getParameter("dob"));
        u.setCollege(request.getParameter("college"));
        u.setCollegePhone(request.getParameter("collegephone"));
        u.setCollegeEmail(request.getParameter("collegeemail"));
        u.setBranch(request.getParameter("branch"));
        u.setPercentDegree(parseDoubleSafe(request.getParameter("markDegree")));
        u.setDegree(request.getParameter("degree"));
        u.setEmail(request.getParameter("email"));
        u.setPhone(request.getParameter("phone"));
        u.setAddress(request.getParameter("address"));
        u.setState(request.getParameter("state"));
        u.setPincode(request.getParameter("pincode"));
        u.setCategory(request.getParameter("category"));
        u.setExperience(parseIntSafe(request.getParameter("experience")));
        u.setCompany(request.getParameter("company"));
        u.setDesignation(request.getParameter("designation"));
        u.setSalary(parseDoubleSafe(request.getParameter("salary")));
        u.setCompanyAddress(request.getParameter("companyAddress"));

        if (isInsert) u.setUsername(request.getParameter("username"));
        return u;
    }

    private int parseIntSafe(String val) {
        try {
            return (val != null && !val.isEmpty()) ? Integer.parseInt(val) : 0;
        } catch (Exception e) {
            return 0;
        }
    }

    private double parseDoubleSafe(String val) {
        try {
            return (val != null && !val.isEmpty()) ? Double.parseDouble(val) : 0.0;
        } catch (Exception e) {
            return 0.0;
        }
    }
}
