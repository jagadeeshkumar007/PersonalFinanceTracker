package com.pft.dao;

import java.sql.Date;
import java.util.List;
import java.util.Optional;

import com.pft.model.Income;

public interface IncomeDao {

	// Find an income record by its ID
	Optional<Income> findById(int id);

	// Retrieve all income records for a specific user
	List<Income> findByUserId(int userId);

	// Retrieve income records for a user within a date range
	List<Income> findByUserIdAndDateRange(int userId, Date startDate, Date endDate);

	// Retrieve income records for a user by category
	List<Income> findByUserIdAndCategory(int userId, int categoryId);

	// Update an existing income record
	boolean update(Income income);

	// Delete an income record by its ID
	boolean delete(int id);

	// Get total income amount for a specific user
	double getTotalIncomeByUserId(int userId);

	// Get total income amount for a user within a date range
	double getTotalIncomeByUserIdAndDateRange(int userId, Date startDate, Date endDate);

	// Save a regular (non-recurring) income record
	Income saveRegularIncome(Income income);

	// Get all regular income records for a user
	List<Income> getRegularIncomes(int userId);

	// Retrieve income records for a user by month and year
	List<Income> findByUserIdAndMonth(int userId, int year, int month);

	// Retrieve income records for a user by year
	List<Income> findByUserIdAndYear(int userId, int year);

	// Retrieve income records for a user on a selected date
	List<Income> findByUserIdAndSelectedDate(Integer userId, Date selectedDate);

}