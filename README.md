# BookVerse Online Library Portal

**Unit:** HF2K - Web Component Development II  
**Stack:** Java 17, Maven WAR, Jakarta EE 10 (GlassFish 7), JSP, EL, JSTL, Custom Tags

## How to Run
1. Open `BookVerse` in IntelliJ IDEA as a Maven project.
2. Deploy to **GlassFish 7.1.1** (`BookVerse:war exploded`).
3. Visit `http://localhost:8080/BookVerse-1.0/`.

## Files & Assignment Requirements
- **8 JSP Pages** (minimum 8): `index.jsp`, `books.jsp`, `book-details.jsp`, `register.jsp`, `process.jsp`, `profile.jsp`, `reservations.jsp`, `error.jsp`
- **3 JavaBeans** (minimum 2): `Book.java`, `Member.java`, `Reservation.java`
- **MVC Controller Servlet**: `BookServlet.java` (`@WebServlet("/books")`)
- **2 Custom Tags / Tag Files** (minimum 2):
  - `StatusBadgeTag.java` + `WEB-INF/tlds/booktag.tld` (`<bv:statusBadge>`)
  - `WEB-INF/tags/bookCard.tag` (`<tags:bookCard>`)
- **JSP Standard Actions**:
  - `jsp:useBean`, `jsp:setProperty` (`process.jsp`, `profile.jsp`)
  - `jsp:getProperty` (`profile.jsp`)
  - `jsp:include`, `jsp:param` (all pages via `header.jsp` and `footer.jsp`)
  - `jsp:forward`, `jsp:param` (`process.jsp`)
  - `jsp:attribute` (`index.jsp`)
- **EL Implicit Objects** (all 10 + `applicationScope` integrated across the real library pages):
  - `pageScope`, `sessionScope`, `applicationScope`, `initParam`, `cookie` (`index.jsp`, `header.jsp`, `footer.jsp`)
  - `requestScope`, `param` (`books.jsp`, `book-details.jsp`, `reservations.jsp`, `profile.jsp`)
  - `paramValues`, `header`, `headerValues`, `cookie`, `pageContext` (`profile.jsp`, `error.jsp`)
- **JSTL Core + fmt**: `c:out`, `c:set`, `c:remove`, `c:if`, `c:choose`, `c:when`, `c:otherwise`, `c:forEach`, `c:catch`, `fmt:formatDate`
