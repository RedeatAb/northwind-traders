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

        // The SQL we want to run
        String query = "SELECT ProductName FROM products";

        // try-with-resources closes the connection, statement and results automatically
        try (Connection connection = DriverManager.getConnection(url, username, password);
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet results = statement.executeQuery()) {

            // Move through the results one row at a time
            while (results.next()) {
                String productName = results.getString("ProductName");
                System.out.println(productName);
            }

        } catch (SQLException e) {
            System.out.println("Could not query the database.");
            e.printStackTrace();
        }
    }
}