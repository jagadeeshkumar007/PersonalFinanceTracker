package com.pft.dao;

import java.util.List;

import com.pft.model.Investment;

public interface InvestmentDao {

	// Retrieve all investments for a specific user
	List<Investment> findAllByUserId(int userId);

	// Find an investment by its ID
	Investment findById(int id);

	// Save a new investment record
	void save(Investment inv);

	// Update an existing investment record
	void update(Investment inv);

	// Delete an investment by its ID
	void delete(int id);

}
