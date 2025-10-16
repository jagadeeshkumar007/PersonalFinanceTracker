package com.pft.dao;

import java.util.List;
import java.util.Map;

import com.pft.model.Loan;
import com.pft.model.LoanPayment;

public interface LoanDao {
	// Retrieve all loans for a specific user
	List<Loan> getLoansByUserId(int userId);

	// Get a loan record by its ID
	Loan getLoanById(int loanId);

	// Save a new loan record
	void saveLoan(Loan loan);

	// Delete a loan record by its ID
	void deleteLoan(int loanId);

	// Get all payments made for a specific loan
	List<LoanPayment> getPaymentsByLoanId(int loanId);

	// Save a new payment made towards a loan
	void savePayment(LoanPayment payment);

	// Update an existing loan record by ID
	int updateLoan(int loanId, Loan loan);

	// Delete a loan payment by its ID
	void deletePayment(int paymentId);

	// Calculate total loan amount for a specific user
	double getTotalLoanAmountByUserId(int userId);

	// Get total loan balance across all users
	double getTotalLoans();

	// Get a map of bank names and their corresponding total loan amounts
	Map<String, Double> getBankNameAndLoans(int userId);

	long getMonthlyCount(int loanId);

}
