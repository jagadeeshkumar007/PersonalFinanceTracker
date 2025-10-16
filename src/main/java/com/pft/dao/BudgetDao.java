package com.pft.dao;

import java.sql.Date;
import java.util.List;

import com.pft.model.Budget;

public interface BudgetDao {
	Budget addBudget(Budget budget); // Add a new budget

	Budget getBudgetById(int id); // Get budget by ID

	List<Budget> getBudgetsByUserId(int userId); // Get budgets for a specific user

	void updateBudget(Budget budget); // Update a budget

	void deleteBudget(int id); // Delete a budget by ID

	Budget getBudgetByCategoryAndMonth(int userId, int categoryId, Date date); // Get budget by user, category, and date

	void saveBudget(Budget budget); // Save or update budget entry

}