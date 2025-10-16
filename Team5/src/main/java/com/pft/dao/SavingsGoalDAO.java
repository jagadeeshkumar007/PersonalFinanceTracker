package com.pft.dao;

import java.math.BigDecimal;
import java.util.List;

import com.pft.model.SavingsContribution;
import com.pft.model.SavingsGoal;

public interface SavingsGoalDAO {

	// Add a new savings goal
	void addSavingsGoal(SavingsGoal savingsGoal);

	// Get bank account names for a user
	List<String> getBankAccountNames(int userId);

	// Delete a savings goal by its ID
	void deleteSavingsGoal(int svgId);

	// Update an existing savings goal
	void updateSavingsGoal(SavingsGoal savingsGoal);

	// Add a contribution to a savings goal
	void addContribution(SavingsContribution savingsContribution, int userId);

	// Get all contributions for a specific savings goal
	List<SavingsContribution> getContributionsByGoalId(int svgId);

	// Get total contributions amount for a specific savings goal
	BigDecimal getTotalContributionsByGoalId(int svgId);

	// Delete a specific savings contribution by ID
	void deleteContribution(int svcId);

	// Update an existing savings contribution
	void updateContribution(SavingsContribution contribution);

	// Retrieve a savings contribution by its ID
	SavingsContribution getContributionById(int svcId);

	// Retrieve a savings goal by its ID
	SavingsGoal getGoalById(int svgId);

	// Get the amount associated with a savings goal
	int getAmount(int svgId);

	// Update bank account associated with a savings goal by goal name
	void updateBankAccountByGoalName(String goalName, int newBankAccount);

	// Retrieve all savings goals for a user
	List<SavingsGoal> getAllSavingsGoals(int userId);

	long getMonthlyCount(int savingGoalId);

}