package com.pft.dao;

import java.sql.Date;
import java.util.List;
import java.util.Optional;

import com.pft.model.Expense;

public interface ExpenseDao {

	// Find an expense by its ID
	Optional<Expense> findById(int id);

	// Retrieve all expenses for a specific user
	List<Expense> findByUserId(int userId);

	// Retrieve expenses for a user within a date range
	List<Expense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate);

	// Retrieve expenses for a user by category
	List<Expense> findByUserIdAndCategory(int userId, int categoryId);

	// Update an existing expense
	boolean update(Expense expense);

	// Delete an expense by its ID
	boolean delete(int id);

	// Get total expenses for a specific user
	double getTotalExpenseByUserId(int userId);

	// Get total expenses for a user within a date range
	double getTotalExpenseByUserIdAndDateRange(int userId, Date startDate, Date endDate);

	// Save a regular (non-recurring) expense
	Expense saveRegularExpense(Expense expense);

	// Get all regular expenses for a user
	List<Expense> getRegularExpenses(int userId);

	// Retrieve expenses for a user by month and year
	List<Expense> findByUserIdAndMonth(int userId, int year, int month);

	// Retrieve expenses for a user by year
	List<Expense> findByUserIdAndYear(int userId, int year);

	// Retrieve expenses for a user on a selected date
	List<Expense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate);

	// Get total expenses for a user in a date range filtered by category
	double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId);

}