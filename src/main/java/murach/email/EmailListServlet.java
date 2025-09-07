package murach.email;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import murach.business.User;
import murach.data.UserDB;

import java.io.IOException;

public class EmailListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String email     = request.getParameter("email");

        User user = new User(firstName, lastName, email);

        // Cookie để index.jsp chào mừng bằng JSTL <c:if>
        if (firstName != null && !firstName.isBlank()) {
            Cookie c = new Cookie("firstName", firstName);
            c.setMaxAge(60*60*24*365*2); // 2 năm
            c.setPath("/");
            response.addCookie(c);
        }

        // Lưu vào file trong WEB-INF (chạy kiểu exploded sẽ OK)
        String filePath = getServletContext().getRealPath("/WEB-INF/emailList.txt");
        try {
            UserDB.insert(user, filePath);
        } catch (IOException e) {
            throw new ServletException("Cannot write to " + filePath, e);
        }

        request.setAttribute("user", user);
        request.getRequestDispatcher("/thanks.jsp").forward(request, response);
    }
}
