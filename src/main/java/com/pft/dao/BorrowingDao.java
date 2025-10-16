package com.pft.dao;

import java.util.List;
import java.util.Map;

import com.pft.model.Borrowing;
import com.pft.model.BorrowingPayment;

public interface BorrowingDao {
	// find borrowings by user id
	List<Borrowing> findBorrowingsByUserId(int userId);

	// find borrowing by id
	Borrowing findById(int id);

	// save borrowing
	void save(Borrowing borrowing);

	// update borrowing
	void update(int id, Borrowing borrowing);

	// delete borrowing
	void delete(int id);

	// Find all payments for a specific borrowing ID
	List<BorrowingPayment> findByBorrowingId(int borrowingId);

	// Find a specific payment by payment ID
	BorrowingPayment findBorrowPaymentById(int paymentId);

	// Save a new borrowing payment
	void save(BorrowingPayment borrowingPayment);

	// Find all payments
	List<BorrowingPayment> findAll(int id);

	// Get total payments for a borrowing
	double getTotalPaymentsForBorrowing(int borrowingId);

	// delete payment for borrowing
	void deleteBorrowingPayment(int borrowpaymentId);

	double getTotalBorrowed(int userId); // Total borrowed across all lenders

	// Get a map of lender names and the total amount borrowed from each
	Map<String, Double> getLenderNameAndAmounts(int userId);
}
