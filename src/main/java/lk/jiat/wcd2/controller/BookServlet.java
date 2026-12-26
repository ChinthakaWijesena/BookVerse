package lk.jiat.wcd2.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.wcd2.model.Book;
import lk.jiat.wcd2.model.Member;
import lk.jiat.wcd2.model.Reservation;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/books")
public class BookServlet extends HttpServlet {

    private void loadDefaultData(ServletContext context) {
        if (context.getAttribute("books") == null) {
            ArrayList<Book> books = new ArrayList<>();
            books.add(new Book(1, "MySQL for Beginners", "Head First", "Database", 5, 1700));
            books.add(new Book(2, "Java for Beginners", "Head First", "Programming", 4, 2700));
            books.add(new Book(3, "Design Patterns", "IBM", "Architecture", 2, 1300));
            books.add(new Book(4, "J2EE for Web App", "Oracle", "Web", 1, 5700));
            books.add(new Book(5, "Web Tech Magazine", "TechPulse", "Magazine", 0, 950));
            context.setAttribute("books", books);
        }

        if (context.getAttribute("reservations") == null) {
            ArrayList<Reservation> reservations = new ArrayList<>();
            reservations.add(new Reservation(1, 2, "Java for Beginners", "Amaya Perera", "Reserved"));
            context.setAttribute("reservations", reservations);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ServletContext context = getServletContext();
        loadDefaultData(context);

        @SuppressWarnings("unchecked")
        ArrayList<Book> books = (ArrayList<Book>) context.getAttribute("books");

        String action = req.getParameter("action");

        if ("details".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            for (Book b : books) {
                if (b.getId() == id) {
                    req.setAttribute("book", b);
                    Cookie lastBook = new Cookie("lastBook", b.getTitle().replace(" ", "_"));
                    resp.addCookie(lastBook);
                    break;
                }
            }
            req.getRequestDispatcher("book-details.jsp").forward(req, resp);
            return;
        }

        if ("search".equals(action)) {
            String q = req.getParameter("q");
            ArrayList<Book> found = new ArrayList<>();
            for (Book b : books) {
                if (q == null || q.trim().isEmpty()
                        || b.getTitle().toLowerCase().contains(q.toLowerCase())
                        || b.getAuthor().toLowerCase().contains(q.toLowerCase())) {
                    found.add(b);
                }
            }
            req.setAttribute("filteredBooks", found);
        }

        req.getRequestDispatcher("books.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ServletContext context = getServletContext();
        loadDefaultData(context);

        @SuppressWarnings("unchecked")
        ArrayList<Book> books = (ArrayList<Book>) context.getAttribute("books");
        @SuppressWarnings("unchecked")
        ArrayList<Reservation> reservations = (ArrayList<Reservation>) context.getAttribute("reservations");

        String action = req.getParameter("action");

        if ("reserve".equals(action)) {
            int bookId = Integer.parseInt(req.getParameter("bookId"));
            HttpSession session = req.getSession();
            Member member = (Member) session.getAttribute("member");
            String memberName = (member != null && member.getName() != null)
                    ? member.getName()
                    : req.getParameter("memberName");

            if (memberName == null || memberName.trim().isEmpty()) {
                memberName = "Guest";
            }

            for (Book b : books) {
                if (b.getId() == bookId && b.getCopies() > 0) {
                    b.setCopies(b.getCopies() - 1);
                    int newId = reservations.size() + 1;
                    reservations.add(new Reservation(newId, b.getId(), b.getTitle(), memberName, "Reserved"));
                    req.setAttribute("message", "Book reserved successfully: " + b.getTitle());
                    break;
                }
            }
            req.getRequestDispatcher("reservations.jsp").forward(req, resp);
            return;
        }

        if ("return".equals(action)) {
            int resId = Integer.parseInt(req.getParameter("id"));
            for (Reservation r : reservations) {
                if (r.getId() == resId && !"Returned".equals(r.getStatus())) {
                    r.setStatus("Returned");
                    for (Book b : books) {
                        if (b.getId() == r.getBookId()) {
                            b.setCopies(b.getCopies() + 1);
                            break;
                        }
                    }
                    req.setAttribute("message", "Marked as returned: " + r.getBookTitle());
                    break;
                }
            }
            req.getRequestDispatcher("reservations.jsp").forward(req, resp);
            return;
        }

        if ("add".equals(action)) {
            String title = req.getParameter("title");
            String author = req.getParameter("author");
            String category = req.getParameter("category");
            int copies = Integer.parseInt(req.getParameter("copies"));
            double price = Double.parseDouble(req.getParameter("price"));

            int newId = books.size() + 1;
            books.add(new Book(newId, title, author, category, copies, price));
            req.setAttribute("message", "New book added: " + title);
            req.getRequestDispatcher("books.jsp").forward(req, resp);
            return;
        }

        doGet(req, resp);
    }
}
