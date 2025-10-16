package com.pft.dao;

import java.sql.Date;
import java.util.List;
import java.util.Optional;

import com.pft.model.Transaction;

public interface TransactionDAO {
	// Save a new transaction
	Transaction save(Transaction transaction);

	// Find a transaction by its ID
	Optional<Transaction> findById(int id);

	// Retrieve all transactions
	List<Transaction> findAll();

	// Retrieve all transactions for a specific user
	List<Transaction> findByUserId(int userId);

	// Retrieve transactions by their type
	List<Transaction> findByType(String type);

	// Retrieve transactions for a user within a date range
	List<Transaction> findByDateRange(int userId, Date startDate, Date endDate);

	// Retrieve transactions for a user filtered by type
	List<Transaction> findByUserIdAndType(int userId, String type);

	// Update an existing transaction
	boolean update(Transaction transaction);

	// Delete a transaction by its ID
	boolean delete(int id);

	// Log a transaction (e.g., for audit or history)
	void logTransaction(Transaction transaction);

	// Retrieve transactions filtered by date range, type, and user
	List<Transaction> getFilteredTransactions(Date fromDate, Date toDate, String type, int userId);

	// Retrieve the last 3 transactions for a user
	List<Transaction> getLast3TransactionsByUser(int userId);

}
