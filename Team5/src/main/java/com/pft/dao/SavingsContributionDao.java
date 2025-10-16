package com.pft.dao;

import java.util.List;
import java.util.Optional;

import com.pft.model.SavingsContribution;

public interface SavingsContributionDao {
	// Save a new savings contribution
	SavingsContribution save(SavingsContribution contribution);

	// Find a savings contribution by its ID
	Optional<SavingsContribution> findById(int id);

	// Retrieve all savings contributions
	List<SavingsContribution> findAll();

	// Find all savings contributions for a specific savings goal
	List<SavingsContribution> findBySavingsGoalId(int savingsGoalId);

	// Update an existing savings contribution
	boolean update(SavingsContribution contribution);

	// Delete a savings contribution by its ID
	boolean delete(int id);

}
