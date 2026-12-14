package com.pluralsight;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Main {

    public static void main(String[] args) {
        // Database location: MySQL on this computer, port 3306, northwind database
        String url = "jdbc:mysql://localhost:3306/northwind";

        // Username and password come from program arguments (so they are not saved in GitHub)
        String username = args[0];
        String password = args[1];

        // Select the four columns we want to display
        String query = "SELECT ProductID, ProductName, UnitPrice, UnitsInStock FROM products";

        // try-with-resources closes the connection, statement and results automatically
        try (Connection connection = DriverManager.getConnection(url, username, password);
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet results = statement.executeQuery()) {

            // Table header
            System.out.printf("%-4s %-40s %8s %6s%n", "Id", "Name", "Price", "Stock");
            System.out.println("---- ---------------------------------------- -------- ------");

            // One formatted line per product
            while (results.next()) {
                int productId = results.getInt("ProductID");
                String productName = results.getString("ProductName");
                double unitPrice = results.getDouble("UnitPrice");
                int unitsInStock = results.getInt("UnitsInStock");

                System.out.printf("%-4d %-40s %8.2f %6d%n",
                        productId, productName, unitPrice, unitsInStock);
            }

        } catch (SQLException e) {
            System.out.println("Could not query the database.");
            e.printStackTrace();
        }
    }
}