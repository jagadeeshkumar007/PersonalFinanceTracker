package com.pft.dao;

import java.util.List;
import java.util.Optional;

import com.pft.model.User;

public interface UserDao {
	// Save a new user
	User save(User user);

	// Find a user by their ID
	Optional<User> findById(int id);

	// Find a user by their email
	Optional<User> findByEmail(String email);

	// Retrieve all users
	List<User> findAll();

	// Update an existing user
	boolean update(User user);

	// Delete a user by their ID
	boolean delete(int id);

	// Check if an email already exists
	boolean emailExists(String email);

	// Update a user's password
	boolean updatePassword(int userId, String newPassword);

	boolean updateProfile(User user);

}
