package com.tap.util;

import java.sql.Connection;
import java.sql.SQLException;

public class TestConnection {
    public static void main(String[] args) {
        Connection connection = null;
        try {
            connection = DBUtil.getConnection();
            if (connection != null && !connection.isClosed()) {
                System.out.println("SUCCESS! The database connection is working.");
            } else {
                System.out.println("FAILURE. Failed to make a connection.");
            }
        } catch (SQLException e) {
            System.out.println("FAILURE. A database error occurred.");
            e.printStackTrace(); // This will print the exact error
        } finally {
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}