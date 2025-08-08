package in.pentagon.studentapp.servlets;

import java.io.IOException;

import in.pentagon.studentapp.dao.StudentDAO;
import in.pentagon.studentapp.dao.StudentDAOImpl;
import in.pentagon.studentapp.dto.Student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/update")
public class update extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		//Student s = new Student();
		StudentDAO sdao = new StudentDAOImpl();
		HttpSession session=req.getSession(false);
		Student s=(Student)session.getAttribute("student");
		if(s!=null) {
			s.setName(req.getParameter("name"));
			s.setPhone(Long.parseLong(req.getParameter("phone")));
			s.setMail(req.getParameter("mail"));
			s.setBranch(req.getParameter("branch"));
			s.setLoc(req.getParameter("loc"));
			boolean res=sdao.updateStudent(s);
			if(res) {
				req.setAttribute("success", "Account Update Successfully");
				RequestDispatcher rd=req.getRequestDispatcher("dashboard.jsp");
				rd.forward(req,resp);
			}
			else {
				req.setAttribute("error", "Failed to Update!");
				RequestDispatcher rd=req.getRequestDispatcher("update.jsp");
				rd.forward(req,resp);
			}
		}
		else {
			req.setAttribute("error", "Session expired!");
			RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
			rd.forward(req,resp);
		}
	}

}
