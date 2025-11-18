<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Music Store</title>

    <!-- INLINE CSS (ALL IN ONE FILE) -->
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f3f3f3;
        }
        header {
            background: #1e1e1e;
            color: #fff;
            padding: 15px;
            text-align: center;
        }
        nav {
            background: #333;
            padding: 10px;
        }
        nav a {
            color: white;
            margin-right: 20px;
            text-decoration: none;
            font-weight: bold;
        }
        nav a:hover {
            color: #ff9800;
        }
        .container {
            width: 80%;
            margin: auto;
            margin-top: 25px;
            background: white;
            padding: 20px;
            border-radius: 4px;
        }
        .product {
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 15px;
        }
        .btn {
            padding: 8px 16px;
            background: #ff9800;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 4px;
        }
        .btn:hover {
            background: #e68900;
        }
    </style>
</head>
<body>

<header>
    <h1>🎵 Music Store</h1>
</header>

<nav>
    <a href="?page=home">Home</a>
    <a href="?page=products">Products</a>
    <a href="?page=cart">Cart</a>
</nav>

<div class="container">

<%
    String page = request.getParameter("page");
    if (page == null) page = "home";

    if (page.equals("home")) {
%>

    <h2>Welcome to the Music Store</h2>
    <p>Your ultimate shop for music albums and instruments.</p>
    <a href="?page=products"><button class="btn">Browse Products</button></a>

<%
    }

    if (page.equals("products")) {

        class Album {
            String title, artist;
            double price;
            Album(String t, String a, double p){
                title = t; artist = a; price = p;
            }
        }

        Album[] albums = {
            new Album("Thriller", "Michael Jackson", 15.99),
            new Album("Back in Black", "AC/DC", 12.49),
            new Album("Dark Side of the Moon", "Pink Floyd", 14.99),
            new Album("21", "Adele", 10.99)
        };

%>

    <h2>Music Products</h2>

    <%
        for (Album a : albums) {
    %>

    <div class="product">
        <h3><%= a.title %></h3>
        <p>Artist: <strong><%= a.artist %></strong></p>
        <p>Price: $<%= a.price %></p>
        <a href="?page=cart&item=<%= a.title %>"><button class="btn">Add to Cart</button></a>
    </div>

    <%
        }  // end for
    } // end products
%>

<%
    if (page.equals("cart")) {
        String item = request.getParameter("item");
        if (item == null) item = "No items added yet";
%>

    <h2>Your Cart</h2>
    <p><strong>Item:</strong> <%= item %></p>

    <button class="btn" onclick="alert('Checkout not implemented')">Checkout</button>

<%
    }
%>

</div>

</body>
</html>
