package com.pft.dao;

import java.sql.Date;
import java.util.List;

import com.pft.model.RecurringExpense;

public interface RecurringExpenseDao {

	// Find recurring expense by its ID
	RecurringExpense findById(Integer id);

	// Find all recurring expenses for a user
	List<RecurringExpense> findByUserId(Integer userId);

	// Add a new recurring expense
	RecurringExpense addRecurringExpense(RecurringExpense recurringExpense);

	// Update an existing recurring expense
	boolean update(RecurringExpense recurringExpense);

	// Delete a recurring expense by its ID
	boolean delete(Integer id);

	// Find recurring expenses for a user filtered by category ID
	List<RecurringExpense> findByUserIdAndCategoryId(Integer userId, Integer categoryId);

	// Find recurring expenses for a user filtered by year and month
	List<RecurringExpense> findByUserIdAndMonth(int userId, int year, int month);

	// Find recurring expenses for a user filtered by year
	List<RecurringExpense> findByUserIdAndYear(int userId, int year);

	// Find recurring expenses for a user filtered by selected date
	List<RecurringExpense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate);

	// Find recurring expenses for a user within a date range
	List<RecurringExpense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate);

	// Calculate total recurring expenses for a user by date range and category
	double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId);

}