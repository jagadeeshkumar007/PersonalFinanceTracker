package com.pft.dao;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import com.pft.model.Category;

public interface CategoryDao {

	// Save a new category
	Category save(Category category);

	// Find a category by its ID
	Optional<Category> findById(int id);

	// Retrieve all categories
	List<Category> findAll();

	// Retrieve categories by type (e.g., income, expense)
	List<Category> findByType(String type);

	// Get all income-related categories
	List<Category> getIncomeCategories();

	// Update an existing category
	boolean update(Category category);

	// Delete a category by its ID
	boolean delete(int id);

	// Get a map of category IDs and names for a given type
	Map<Integer, String> categoryMap(String type);

	// Get all categories (general method)
	List<Category> getCategories();

	// Get all expense-related categories
	List<Category> getExpCategories();

}