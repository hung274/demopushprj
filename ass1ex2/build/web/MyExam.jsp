<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    List<String[]> history = (List<String[]>) session.getAttribute("history");
    if (history == null) {
        history = new ArrayList<>();
        session.setAttribute("history", history);
    }

    String str = request.getParameter("str");
    String result = "";
    String error = "";
    String action = request.getParameter("action");

    if ("MIN WORD".equals(action)) {
        if (str == null || str.trim().isEmpty()) {
            error = "You must input string str";
        } else {
            String[] words = str.trim().split("\\s+");
            int minLen = Integer.MAX_VALUE;
            for (String w : words) {
                if (w.length() < minLen) {
                    minLen = w.length();
                }
            }
            StringBuilder sb = new StringBuilder();
            for (String w : words) {
                if (w.length() == minLen) {
                    sb.append(w).append(", ");
                }
            }
            result = sb.substring(0, sb.length() - 2); // remove last comma
            history.add(new String[]{str, result});
        }
    }

    if ("SORT".equals(action)) {
        Collections.sort(history, (a, b) -> b[0].compareToIgnoreCase(a[0]));
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>MyExam</title>
</head>
<body>
    <form action="MyExam.jsp" method="post">
        <table>
            <tr>
                <td><label>Enter a string(str):</label></td>
                <td><input type="text" name="str" value="<%= (str != null) ? str : "" %>"/></td>
            </tr>
            <tr>
                <td><label>Result:</label></td>
                <td><input type="text" name="result" readonly value="<%= result %>"/></td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="submit" name="action" value="MIN WORD" />
                    <input type="submit" name="action" value="SORT" />
                    <span style="color:red"><%= error %></span>
                </td>
            </tr>
        </table>
    </form>

    <h3>String str | Result</h3>
    <table border="1">
        <tr><th>String str</th><th>Result</th></tr>
        <%
            for (String[] row : history) {
        %>
            <tr>
                <td><%= row[0] %></td>
                <td><%= row[1] %></td>
            </tr>
        <%
            }
        %>
    </table>
</body>
</html>
