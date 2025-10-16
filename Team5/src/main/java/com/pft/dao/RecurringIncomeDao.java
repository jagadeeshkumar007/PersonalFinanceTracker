package com.pft.dao;

import java.sql.Date;
import java.util.List;

import com.pft.model.RecurringIncome;

public interface RecurringIncomeDao {

	// Find recurring income by its ID
	RecurringIncome findById(Integer id);

	// Find all recurring incomes for a user
	List<RecurringIncome> findByUserId(Integer userId);

	// Add a new recurring income
	RecurringIncome addRecurringIncome(RecurringIncome recurringIncome);

	// Update an existing recurring income
	boolean update(RecurringIncome recurringIncome);

	// Delete a recurring income by its ID
	boolean delete(Integer id);

	// Find recurring incomes for a user filtered by category ID
	List<RecurringIncome> findByUserIdAndCategoryId(Integer userId, Integer categoryId);

	// Find recurring incomes for a user filtered by year and month
	List<RecurringIncome> findByUserIdAndMonth(int userId, int year, int month);

	// Find recurring incomes for a user filtered by year
	List<RecurringIncome> findByUserIdAndYear(int userId, int year);

	// Find recurring incomes for a user filtered by selected date
	List<RecurringIncome> findByUserIdAndSelectedDate(Integer userId, Date selectedDate);

	// Find recurring incomes for a user within a date range
	List<RecurringIncome> findByUserIdAndDateRange(int userId, Date startDate, Date endDate);

}