package com.pft.dao.impl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.pft.dao.LoanDao;
import com.pft.model.Loan;
import com.pft.model.LoanPayment;

@Repository
public class LoanDaoImpl implements LoanDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	// === Loan Methods ===

	@Override
	public long getMonthlyCount(int loanId) {
		String sql = "select count(payment_id) from loan_payments where loan_id=? and extract(month from payment_date)=EXTRACT(MONTH FROM CURRENT_DATE)";
		return jdbcTemplate.queryForObject(sql, Long.class, loanId);
	}

	@Override
	public List<Loan> getLoansByUserId(int userId) {
		String sql = "SELECT * FROM loans WHERE usr_id = ?";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Loan.class), userId);
	}

	@Override
	public Loan getLoanById(int loanId) {
		String sql = "SELECT * FROM loans WHERE loan_id = ?";
		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(Loan.class), loanId);
	}

	@Override
	public void saveLoan(Loan loan) {
		String sql = "INSERT INTO loans (usr_id, bank_name, amount, tenure_period, amount_to_be_paid_monthly) VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, loan.getUsr_id(), loan.getBank_name(), loan.getAmount(), loan.getTenure_period(),
				loan.getAmount_to_be_paid_monthly());
	}

	@Override
	public void deleteLoan(int loanId) {
		String sql = "DELETE FROM loans WHERE loan_id = ?";
		jdbcTemplate.update(sql, loanId);
	}

	@Override
	public List<LoanPayment> getPaymentsByLoanId(int loanId) {
		String sql = "SELECT * FROM loan_payments WHERE loan_id = ?";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(LoanPayment.class), loanId);
	}

	@Override
	public void savePayment(LoanPayment payment) {
		// Insert payment into loan_payments table
		String sql = "INSERT INTO loan_payments (loan_id, bank_name, payment_date, amount_paid) VALUES (?, ?, ?, ?)";

		// Insert the payment details
		if (jdbcTemplate.update(sql, payment.getLoan_id(), payment.getBank_name(), payment.getPayment_date(),
				payment.getAmount_paid()) == 1) {

			// Update the loan's total paid amount (not the remaining amount)
			String updateLoanPaidQuery = "UPDATE loans SET amount_paid = amount_paid + ? WHERE loan_id = ?";
			jdbcTemplate.update(updateLoanPaidQuery, payment.getAmount_paid(), payment.getLoan_id());
		}
	}

	@Override
	public void deletePayment(int paymentId) {
		// First, retrieve the amount_paid for the payment being deleted
		String getAmountPaidQuery = "SELECT amount_paid FROM loan_payments WHERE payment_id = ?";
		Double amountPaid = jdbcTemplate.queryForObject(getAmountPaidQuery, Double.class, paymentId);

		if (amountPaid != null) {
			// Now, delete the payment from loan_payments
			String deletePaymentQuery = "DELETE FROM loan_payments WHERE payment_id = ?";
			jdbcTemplate.update(deletePaymentQuery, paymentId);

			// Update the loan's amount_paid by subtracting the amount_paid
			String updateLoanPaidQuery = "UPDATE loans SET amount_paid = amount_paid - ? WHERE loan_id = (SELECT loan_id FROM loan_payments WHERE payment_id = ?)";
			jdbcTemplate.update(updateLoanPaidQuery, amountPaid, paymentId);
		}
	}

	@Override
	public int updateLoan(int loanId, Loan loan) {
		// TODO Auto-generated method stub
		return jdbcTemplate.update(
				"update loans set bank_name=?,amount=?,tenure_period=?,amount_to_be_paid_monthly=? where loan_id=?",
				loan.getBank_name(), loan.getAmount(), loan.getTenure_period(), loan.getAmount_to_be_paid_monthly(),
				loanId);
	}

	// to find sum of all loans of particular user
	@Override
	public double getTotalLoanAmountByUserId(int userId) {
		String sql = "SELECT COALESCE(SUM(amount), 0) FROM loans WHERE usr_id = ?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId);
	}

	@Override
	public double getTotalLoans() {
		String sql = "SELECT COALESCE(SUM(amount), 0) FROM loans"; // SQL query to sum all loan amounts
		return jdbcTemplate.queryForObject(sql, Double.class); // Execute query and return the result as a double
	}

	// Method to get bank names and their associated loan balances
	@Override
	public Map<String, Double> getBankNameAndLoans(int userId) {
		String sql = "SELECT bank_name, amount FROM loans where usr_id=?";

		return jdbcTemplate.query(sql, rs -> {
			Map<String, Double> resultMap = new java.util.HashMap<>();
			while (rs.next()) {
				String bankName = rs.getString("bank_name");
				Double loanAmount = rs.getDouble(2);
				resultMap.put(bankName, loanAmount);
			}
			return resultMap; // Return a map of bank names and loan balances
		}, userId);
	}
}
