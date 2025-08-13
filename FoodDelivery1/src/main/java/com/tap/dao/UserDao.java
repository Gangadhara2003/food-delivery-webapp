package com.tap.dao;

import com.tap.model.User;
import java.util.List;

public interface UserDao {
    User getUserByEmail(String email);
    boolean addUser(User user);
    void updateUser(User user);
    void updatePassword(int userId, String newPassword);
    List<User> getAllUsers();
}