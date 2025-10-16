
package com.pft.dao;

import java.util.List;
import java.util.Map;

import com.pft.model.Lending;
import com.pft.model.LendingReceivedPayment;

public interface LendingDao {
	// Retrieve all lendings for a specific user
	List<Lending> getLendingsByUserId(int userId);

	// Get a lending record by its ID
	Lending getLendingById(int lendingId);

	// Save a new lending record
	void saveLending(Lending lending);

	// Delete a lending record by its ID
	void deleteLending(int lendingId);

	// Get all payments received for a specific lending
	List<LendingReceivedPayment> getPaymentsByLendingId(int lendingId);

	// Save a new payment received for a lending
	void savePayment(LendingReceivedPayment payment);

	// Update an existing lending record by ID
	int updateLending(int lendingId, Lending lending);

	// Delete a lending payment by its ID
	void deleteLendingPayment(int paymentId);

	// Get the total amount lent by a specific user
	double getTotalLendingAmountByUserId(int userId);

	// Get a map of borrower names and the amounts they owe
	Map<String, Double> getBorrowerNameAndAmounts(int userId);

	// Get the total amount lent across all users
	double getTotalLendedAmount(int userId);

	long getMonthlyCount(int lendingId);

}
