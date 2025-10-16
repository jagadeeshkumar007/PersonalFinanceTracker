package com.pft.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.LoanDao;
import com.pft.model.Loan;
import com.pft.model.LoanPayment;

@Service
public class LoanService {

	@Autowired
	private LoanDao loanDao;

	public List<Loan> getLoansByUserId(int userId) {
		return loanDao.getLoansByUserId(userId);
	}

	public Loan getLoanById(int loanId) {
		return loanDao.getLoanById(loanId);
	}

	public void saveLoan(Loan loan) {
		loanDao.saveLoan(loan);
	}

	public void deleteLoan(int loanId) {
		loanDao.deleteLoan(loanId);
	}

	public List<LoanPayment> getPaymentsByLoanId(int loanId) {
		return loanDao.getPaymentsByLoanId(loanId);
	}

	public void savePayment(LoanPayment payment) {
		loanDao.savePayment(payment);
	}

	public void updateLoan(int loanId, Loan loan) {
		// TODO Auto-generated method stub
		loanDao.updateLoan(loanId, loan);
	}

	public void deletePayment(int paymentId) {
		loanDao.deletePayment(paymentId);
	}

	public double getTotalLoanAmountByUserId(int userId) {
		return loanDao.getTotalLoanAmountByUserId(userId);
	}

	public double getTotalLoans() {
		return loanDao.getTotalLoans(); // Delegate call to DAO
	}

	public Map<String, Double> getBankNameAndLoans(int userId) {
		return loanDao.getBankNameAndLoans(userId); // Delegate call to DAO
	}

	public long getMonthlyCount(int loanId) {
		return loanDao.getMonthlyCount(loanId);
	}
}
